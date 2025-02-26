From: "patcher-ms" <patcher-ms@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nginx: `recommendedProxyConfig` confusion around `proxy_set_header`
Date: Wed, 26 Feb 2025 00:20:39 +0000
Message-ID: <385131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385131
X-GitHub-Login: patcher-ms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

According to [nginx documentation for `proxy_set_header`](https://nginx.org/en/docs/http/ngx_http_proxy_module.html#proxy_set_header):
> These directives are inherited from the previous configuration level if and only if there are no proxy_set_header directives defined on the current level.

`services.nginx.recommendedProxySettings` sets some configuration inside the `http` context including:
```
proxy_set_header        "Connection" "";
```
but there is also `services.nginx.virtualHosts.<name>.locations.<name>.recommendedProxySettings` which sets:
```
proxy_set_header        Host $host;
proxy_set_header        X-Real-IP $remote_addr;
proxy_set_header        X-Forwarded-For $proxy_add_x_forwarded_for;
proxy_set_header        X-Forwarded-Proto $scheme;
proxy_set_header        X-Forwarded-Host $host;
proxy_set_header        X-Forwarded-Server $host;
```
This has the effect that if both the `recommendedProxySettings` are set we're not going to remove the `Connection` header because we have already other `proxy_set_header` directives preventing inheritance from the `http` context.

Should `proxy_set_header Connection "";` be moved inside `recommendedProxyConfig ` so it will be picked up regardless of which of the `recommendedProxySettings` the user enables? https://github.com/NixOS/nixpkgs/blob/88a55dffa4d44d294c74c298daf75824dc0aafb5/nixos/modules/services/web-servers/nginx/default.nix#L99

### Steps to reproduce

Enable both `services.nginx.recommendedProxySettings` and `services.nginx.virtualHosts.<name>.locations.<name>.recommendedProxySettings` or even just `services.nginx.virtualHosts.<name>.locations.<name>.recommendedProxySettings` alone and observe the headers passed to the proxied server. It will include `Connection: close`.

### Expected behaviour

I believe here we want to remove it to allow connection keepalive to work.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.12-5-pve, NixOS, 25.05 (Warbler), 25.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/pgg4vm83q0kr4hxzcwhdgdiv2yfnh3dw-source`
```
### Notify maintainers

pinging nginx package's listed maintainers (given the core module seems not to list any):
@fpletz @RaitoBezarius @dasJ @Conni2461 @helsinki-Jo @ulrikstrid and @SuperSandro2000 who worked on https://github.com/NixOS/nixpkgs/pull/196154

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/385131
