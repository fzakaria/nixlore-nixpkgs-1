From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nginx: avoid restarts and reload whenever possible
Date: Fri, 18 Oct 2024 19:08:59 +0000
Message-ID: <349604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349604
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nginx is often used at the front of a web application stack as the single component handling incoming and further processing requests. Hence, restarts of nginx can interrupt the availability of the whole web application and should be avoided wherever acceptable. Instead, reloading can be used for most config changes and even for package upgrades.

The `reloadIfChanged` option is deprecated and frowned upon nowadays, instead `reloadTriggers` are recommended. In his [Discourse post on reloadTriggers](https://discourse.nixos.org/t/reload-triggers-now-on-unstable-call-for-migration/17815), @dasJ mentions as a motivating factor:
> When changing anything about the unit and reloadIfChanged=true is set, the unit is reloaded no matter why it changed. This is bad because all unit options only get applied when restarting the unit (at least for .services units). This is already bad for adding sandboxing options like ProtectSystem= but it gets even worse for package updates. 

Unfortunately, some of the changes that can be applied to nginx with a reload also cause unit changes. So the main challenge is:
for some unit changes we want the service to be restarted, for some we want a reload instead.

## cases for reloading nginx (that cause restarts as of now)

- **config changes:** When the nginx config changes, nginx supports reloading its config without interruption. This is already exposed as `services.nginx.enableReload`, but still causes restarts in at least one common case:
*Adding new vhosts* with acme certificates still causes `nginx.service` to restart. Why? Adding or removing an acme certificate adds or removes the corresponding `acme-*.service` units from the dependencies of the `nginx.service` unit. => Unit file changes => service is restarted during switch-to-configuration.

- **package upgrades:** Nginx is able to replace its binary doing runtime by replacing the master process and switching over its workers. We have [implemented this for our nginx module fork](https://github.com/flyingcircusio/fc-nixos/blob/07f85a9d503283218e834a682846f771f560e6a5/nixos/services/nginx/base-module.nix#L474), but as the implementation relies on `reloadIfChanged` we cannot immediately upstream this.  
  The challenge here, again, is that a changed `ExecStart` path causes the unit file to change and, consequently, the service to be restarted. We might get around though with referencing a static symlink to the actual binary in `ExecStart`, then the question remains on how to change this symlink after package update. This cannot be done in an `ExecStartPre` (because unit file changes when store path changes`, but maybe in a separate oneshot service that runs before?

## cases where nginx restarts are still necessary

- **changes to sandboxing and other constraints**: When you further a service by improving sandboxing and other namespacing conditions or (I/O) constraints, you definitely want them to take effect immediately after rolling out this new configuration. Silently leaving the service running can be seen as a security risk.  
  Unfortunately, the need to restart the service is again derived from a changed unit file.

## implementation ideas

- From my understanding, it is not possible to use `reloadTriggers` in a way that prevents the service from restarting when properties apart from `X-ReloadIfChanged` have changed.
- We could stop automatic restaring of `nginx.service` altogether by setting `systemd.service.nginx.restartIfChanged = false` and trigger service restarts and reloads from an independent service that is able to do a more nuanced analysis of unit file changes. This is slightly inspired by [nginx-config-reload-service](https://github.com/NixOS/nixpkgs/blob/a8f84a9dffb7805a2668004e1a3e427bdbc48413/nixos/modules/services/web-servers/nginx/default.nix#L1325), possibly we can even fold this functionality into that existing service?

If there's an obvious and proper way of doing this, I'm glad to learn about it. If not, the crude workarounds for building this might signal a need for such a mechanism in the NixOS service management logic. Or if the workaround turns out to be rather harmless, we might decide that this is a rare requirement for a service and accept case-by-case workarounds.

I'll be at NixCon 2024 (Berlin) and am happy to discuss this further. :)

### Notify maintainers

@dasJ for the `reloadTriggers`
nginx maintainers: @fpletz @ajs124 @RaitoBezarius
acme team: @aanderse @arianvp @emilazy @floki @andrew-d @m1cr0man (because of the acme service dependencies)

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/349604
