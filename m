From: "C4E5G3" <C4E5G3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update build failure: fontconfig/conf.d/10-hm-fonts.conf
Date: Sat, 03 May 2025 12:32:04 +0000
Message-ID: <403907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403907
X-GitHub-Login: C4E5G3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

24.11 / unstable

### Steps to reproduce

When I go to update Nixos (with a flake) I am getting this error pertaining to fontconfig in home manager.



### Relevant log output

```console
error:
       … while calling the 'head' builtin
         at /nix/store/zggank8h7rfa8p2rrnwymjcpj3k4ds5l-source/lib/attrsets.nix:1534:13:
         1533|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1534|             head values
             |             ^
         1535|           else

       … while evaluating the attribute 'value'
         at /nix/store/zggank8h7rfa8p2rrnwymjcpj3k4ds5l-source/lib/modules.nix:1084:7:
         1083|     // {
         1084|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1085|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/zggank8h7rfa8p2rrnwymjcpj3k4ds5l-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `warnings':

       … while evaluating definitions from `/nix/store/zggank8h7rfa8p2rrnwymjcpj3k4ds5l-source/nixos/modules/system/boot/systemd.nix':

       … while evaluating the option `systemd.services.home-manager-marcus.serviceConfig':

       … while evaluating definitions from `/nix/store/dg5x5lwh5l88bllhnz31r92vqvzwvzf3-source/nixos':

       … while evaluating the option `home-manager.users.marcus.home.file."/home/marcus/.config/fontconfig/conf.d/10-hm-fonts.conf".source':

       … while evaluating definitions from `/nix/store/dg5x5lwh5l88bllhnz31r92vqvzwvzf3-source/modules/files.nix':

       … while evaluating the option `home-manager.users.marcus.home.file."/home/marcus/.config/fontconfig/conf.d/10-hm-fonts.conf".text':

       … while evaluating definitions from `/nix/store/dg5x5lwh5l88bllhnz31r92vqvzwvzf3-source/modules/misc/xdg.nix':

       … while evaluating the option `home-manager.users.marcus.xdg.configFile."fontconfig/conf.d/10-hm-fonts.conf".text':

       … while evaluating definitions from `/nix/store/dg5x5lwh5l88bllhnz31r92vqvzwvzf3-source/modules/misc/fontconfig.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'maintainers' missing
       at /nix/store/28jyw2ykkcq2cp53av917hl4phwq637a-source/wrapper.nix:310:9:
          309|         license
          310|         maintainers
             |         ^
          311|         platforms
┏━ 1 Errors: 
 ⋮ 
┃        … while evaluating the option `home-manager.users.marcus.home.file."/home/marcus/.config/fo…
┃ 
┃        … while evaluating definitions from `/nix/store/dg5x5lwh5l88bllhnz31r92vqvzwvzf3-source/mod…
┃ 
┃        … while evaluating the option `home-manager.users.marcus.xdg.configFile."fontconfig/conf.d/…
┃ 
┃        … while evaluating definitions from `/nix/store/dg5x5lwh5l88bllhnz31r92vqvzwvzf3-source/mod…
┃ 
┃        (stack trace truncated; use '--show-trace' to show the full, detailed trace)
┃ 
┃        error: attribute 'maintainers' missing
┃        at /nix/store/28jyw2ykkcq2cp53av917hl4phwq637a-source/wrapper.nix:310:9:
┃           309|         license
┃           310|         maintainers
┃              |         ^
┃           311|         platforms
┣━━━                                                             
┗━ ∑ ⚠ Exited with 1 errors reported by nix at 13:39:54 after 13s
Error: 
   0: Command exited with status Exited(1)

Location:
   src/commands.rs:151
```

### Additional context

_No response_

### System metadata

```
 ⚡⚡ on 🐢 main [!] 🌴🌴 nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/plgd01gl1wvxyaxw2iafcr739s5icrsf-stdenv-linux
copying path '/nix/store/plgd01gl1wvxyaxw2iafcr739s5icrsf-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.23, NixOS, 25.05 (Warbler), 25.05.20250417.b024ced`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.1`
 - nixpkgs: `/nix/store/isfbldda5j8j6x3nbv1zim0c0dpf90v8-source`
```

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/403907
