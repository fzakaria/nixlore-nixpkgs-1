From: "MatthieuBarthel" <MatthieuBarthel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gitlab: cannot reference gitlab-rake and gitlab-rails packages to get their nix store full paths
Date: Tue, 22 Oct 2024 08:01:50 +0000
Message-ID: <350422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350422
X-GitHub-Login: MatthieuBarthel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I asked [on discourse](https://discourse.nixos.org/t/get-the-nix-store-path-of-an-executable-built-as-a-derivation-inside-a-nixos-module-gitlab-rails/54688) and it seems we should be able to "access" the gitlab-rake and gitlab-rails packages from outside of the service module.

### Steps To Reproduce
I have no way to get theses packages full path in the nix store, by example the following fails:
```nix
"${pkgs.gitlab.gitlab-rails}/bin/gitlab-rails"
"${pkgs.gitlab-rails}/bin/gitlab-rails"
```
### Expected behavior
Being able to get the executable full path in the nix store, I believe those 2 wrappers have no usage without gitlab and may be build directly in the main derivation, so we would access them like:
```nix
"${pkgs.gitlab}/bin/gitlab-rails"
```
### Notify maintainers
@globin @krav @talyz @yayayayaka

Thank you all <3

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.57, NixOS, 24.05 (Uakari), 24.05.20241017.4eb33fe`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - nixpkgs: `/nix/store/z7j461v8da67nwrad4xz50dx2l5wk0wz-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/350422
