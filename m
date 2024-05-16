From: "tbaumann" <tbaumann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.openvpn.servers.<name>.authUserPass should allow paths
Date: Thu, 16 May 2024 18:21:30 +0000
Message-ID: <312283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312283
X-GitHub-Login: tbaumann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
services.openvpn.servers.<name>.authUserPass.password = "SECRET";
```
is very useful. But it's also quite a bad pattern because it exposes the password in clear in the config and nix store.

Most Nixos users use agenix for the purpose. But using strings is still a total antipattern and not compatible with agenix best practices.

It would be best if `services.openvpn.servers.<name>.authUserPass` could also be of type path pointing to a local file (outside of nix store!) that is used at runtime.

bad
```nix
authUserPass.password = builtins.readFile config.age.secrets.stack_baumann-cbxgate_cbxnet_de-password.path; 
```
good
```nix
authUserPass = config.age.secrets.stack_baumann-cbxgate_cbxnet_de-password.path; 
```
### Expected behavior

Allow paths for `authUserPass`.

### Notify maintainers
@viric
@peterhoeg

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
› nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.9, NixOS, 24.05 (Uakari), 24.05.20240512.3281bec`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/y1nw9w1s0ly6442igksfq29v0cfbnmfd-source`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/312283
