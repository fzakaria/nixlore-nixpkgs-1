From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos: nginx: setting `forceSSL` and `listen` can be silently weird
Date: Thu, 07 Mar 2024 00:18:43 +0000
Message-ID: <293897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293897
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Under `services.nginx.virtualHosts.<name>`; Setting a `listen` config that has no non-ssl listen and `forceSSL` generates a `server {` block in the final nginx config with no `listen` parameter, which nginx happily throws away with no warning.

### Steps To Reproduce
`nix build github:shelvacu/nixpkgs-nginx-bug#nixosConfigurations.default.config.system.build.toplevel && cat result/etc/nginx/nginx.conf`

See that the first `server {` block is missing a `listen` clause

### Expected behavior
Either add an assert so this fails to build, or automatically add a listen clause if one isn't present

I'm not 100% sure which is the proper solution why this is an issue and not a PR

### Notify maintainers

@fpletz @ajs124 @raitobezarius

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/293897
