From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Guidelines / Recommendations for when to configure nginx in a service module?
Date: Sat, 30 Dec 2023 13:14:40 +0000
Message-ID: <277723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277723
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Context & Motivation

A lot of NixOS modules configuring web-services also provide configuring a reverse-proxy (usually `nginx`). Most common examples are:

* `services.nextcloud`
* `services.mastodon`
* `services.discourse`
* many more.

There are in fact a few good reason why this is done:

* if the software is written in PHP it usually requires a non-trivial configuration involving rewrite rules, serving static content (mostly images/stylesheets/scripts) and forwarding requests against `.php` files to php-fpm.
* if upstream provides a reasonably well, production-grade configuration, it might be sensible to keep it in nixpkgs to avoid having every administrator to upgrade the config when updating the service[1]. Also, the maintainer of such a module is probably more experienced with the software than the administrator using the module.

However, I recently started getting some doubts whether adding nginx configurations to service-modules is generally a good idea.

# Issues with nginx configurations

Since there's no standardization (e.g. `configureNginx` vs `nginx.enable`, does the module also configure TLS&ACME?), you have to check for every single module how (and if) there's nginx configuration already provided because there's a high chance to encounter subtle differences. If there's something you need to change, that can become pretty hard because of that since nginx uses `extraConfig` rather than RFC42-style settings for a lot of stuff[2], an example is whether or not to add HSTS headers:

* https://github.com/NixOS/nixpkgs/pull/172926
* https://github.com/NixOS/nixpkgs/pull/276496#discussion_r1435867787

The stance I have on that is actually quite inconsistent: for Nextcloud, I came to the conclusion that it's the best if we try to stay as close to the upstream suggestions as possible. But on other modules I don't think it's good to inconsistently configure additional things (especially if there are no guidelines recommending that). My fear is that people might learn by accident that e.g. forceSSL implies HSTS, but that's only the case because of some magic a random list of modules is doing[3].

In fact, we have this problem already. You'll always have to look what to do when configuring nginx with TLS and ACME for $serviceModule.

Next up, all of that machinery doesn't help at all in cases where the vhost isn't on the same machine as the service and that's something I'd consider rather common these days.

# Moving forward

A bunch of ideas I have:

* prohibit modules to provide nginx configurations for services that have their own server builtin (e.g. nodejs, uwsgi, Go/Rust binaries).
* if there's a good reason to provide that regardless (e.g. for load balancing synapse workers), we may want to consider doing that in its own module (something like `services.nginx-vhosts.matrix-synapse`? That way it might also be possible to point the proxyPass to a different machine).
* either provide the standard configuration from upstream or try to do as few things as possible.
  * does that mean we still enable TLS by default?

And finally, what do we do with existing modules?

CCing a few people who may have an opinion here: @lheckemann @RaitoBezarius @mweinelt @Izorkin @SuperSandro2000 

[1] an extreme example is probably `ocmProviderIsNotAStaticDirAnymore` in `nextcloud` ;-)
[2] I know that it will be very hard to implement that for nginx.
[3] I'm well-aware that both of my positions contradict here, that's part of the reason why I'm opening this issue :) 

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/277723
