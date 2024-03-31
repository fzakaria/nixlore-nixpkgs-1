From: "Magicloud" <Magicloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: virtualbox
Date: Sun, 31 Mar 2024 14:01:31 +0000
Message-ID: <300483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300483
X-GitHub-Login: Magicloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Having following configuration:
```
  virtualisation = {
    virtualbox = {
      host = {
        enable = true;
        enableExtensionPack = true;
        headless = true;
        enableWebService = true;
      };
    };
  };
```
2. # nixos-rebuild switch

### Build log
```
info: soapH-noinline-12.cpp
split-soapC: Created 12 files.
/build/VirtualBox-7.0.12/kBuild/bin/linux.amd64/kmk_sed -f /build/VirtualBox-7.0.12/src/VBox/Main/webservice/soap-header-strip-inline.sed \
        --output "/build/VirtualBox-7.0.12/out/linux.amd64/release/obj/webservice/soapH.h" \
        "/build/VirtualBox-7.0.12/out/linux.amd64/release/obj/webservice/soapH.h.tmp"
kmk_builtin_rm -f -- "/build/VirtualBox-7.0.12/out/linux.amd64/release/obj/webservice/soapH.h.tmp" "/build/VirtualBox-7.0.12/out/linux.amd64/release/obj/webservice/soapH-noinline.cpp"
kmk_builtin_append /build/VirtualBox-7.0.12/out/linux.amd64/release/obj/webservice/gsoap_generate_all_ts done
kmk: *** Exiting with status 2
kBuild: Generating /build/VirtualBox-7.0.12/out/linux.amd64/release/obj/vboxjws-gen/jwsgen/jwsglue.list
wsimport -Xnocompile -p org.virtualbox_7_0.jaxws -d /build/VirtualBox-7.0.12/out/linux.amd64/release/obj/vboxjws-gen/jwsgen/java /build/VirtualBox-7.0.12/out/linux.amd64/release/obj/webservice/vboxwebService.wsdl
kmk: wsimport: Command not found
kmk: *** [/build/VirtualBox-7.0.12/src/VBox/Main/webservice/Makefile.kmk:529: /build/VirtualBox-7.0.12/out/linux.amd64/release/obj/vboxjws-gen/jwsgen/jwsglue.list.ts] Error 127
error: builder for '/nix/store/qlc9k4sldxkmimhyiwbsh90mbw811f20-virtualbox-7.0.12.drv' failed with exit code 2
```
### Additional context

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.23, NixOS, 23.11 (Tapir), 23.11.5742.219951b495fc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"home-manager-23.11.tar.gz, nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/300483
