From: "kfish610" <kfish610@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: coqPackages.vscoq-language-server: exists in 24.11 but not in unstable?
Date: Thu, 20 Mar 2025 00:17:19 +0000
Message-ID: <391410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391410
X-GitHub-Login: kfish610
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I used to have vscoq-language-server in my packages, now I get "attribute 'vscoq-language-server' missing". When searching online, I see that it is still available in 24.11, but appears to be gone in unstable, despite the derivation still being in git?

### Steps to reproduce

After running nix flake update, having "coqPackages.vscoq-language-server" in your packages (in my case `home.packages`) causes an error. Indeed, while the [package is listed for 24.11](https://search.nixos.org/packages?channel=24.11&from=0&size=50&sort=relevance&type=packages&query=vscoq), it is [missing for unstable](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=vscoq).

I checked, and the file seems unchanged in master as compared to the 24.11, but unfortunately I don't know enough about nixpkgs's architecture to check anything further https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/coq-modules/vscoq-language-server/default.nix

My dotfiles are here, though the currently pushed version has the package commented out: https://github.com/kfish610/dots

### Expected behaviour

The package should still be available.

### Screenshots

_No response_

### Relevant log output

```console
error:
       … while calling the 'head' builtin
         at /nix/store/vxji3rfnchgl7c7iihisnfpf3kdx9vvi-source/lib/attrsets.nix:1574:11:
         1573|         || pred here (elemAt values 1) (head values) then
         1574|           head values
             |           ^
         1575|         else

       … while evaluating the attribute 'value'
         at /nix/store/vxji3rfnchgl7c7iihisnfpf3kdx9vvi-source/lib/modules.nix:927:9:
          926|     in warnDeprecation opt //
          927|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          928|         inherit (res.defsFinal') highestPrio;

       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/vxji3rfnchgl7c7iihisnfpf3kdx9vvi-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `warnings':

       … while evaluating definitions from `/nix/store/vxji3rfnchgl7c7iihisnfpf3kdx9vvi-source/nixos/modules/system/boot/systemd.nix':

       … while evaluating the option `systemd.services.home-manager-kfish.serviceConfig':

       … while evaluating definitions from `/nix/store/h90slbsn95vmjcbh1cp1cxlprnd2dblh-source/nixos':

       … while evaluating the option `home-manager.users.kfish.home.file."/home/kfish/.config/fontconfig/conf.d/10-hm-fonts.conf".source':

       … while evaluating definitions from `/nix/store/h90slbsn95vmjcbh1cp1cxlprnd2dblh-source/modules/files.nix':

       … while evaluating the option `home-manager.users.kfish.home.file."/home/kfish/.config/fontconfig/conf.d/10-hm-fonts.conf".text':

       … while evaluating definitions from `/nix/store/h90slbsn95vmjcbh1cp1cxlprnd2dblh-source/modules/misc/xdg.nix':

       … while evaluating the option `home-manager.users.kfish.xdg.configFile."fontconfig/conf.d/10-hm-fonts.conf".text':

       … while evaluating definitions from `/nix/store/h90slbsn95vmjcbh1cp1cxlprnd2dblh-source/modules/misc/fontconfig.nix':

       … while evaluating the option `home-manager.users.kfish.home.packages':

       … while evaluating definitions from `/nix/store/h55sjshap289ww94q3ydzvwlfnzzk46y-source/home/packages/programming.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'coq-lsp' missing
       at /nix/store/h55sjshap289ww94q3ydzvwlfnzzk46y-source/home/packages/programming.nix:30:7:
           29|       # coqPackages.vscoq-language-server
           30|       coqPackages.coq-lsp
             |       ^
           31|
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.14, NixOS, 25.05 (Warbler), 25.05.20250218.73cf49b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"home-manager, nixos"`
 - channels(kfish): `"home-manager"`
 - nixpkgs: `/nix/store/kdynjy1mbgkdg4p196v9gx6ljpf7q4nk-source`

### Notify maintainers

@CohenCyril 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/391410
