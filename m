From: "boletus-edulis" <boletus-edulis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsMusl.go
Date: Tue, 23 Apr 2024 17:34:11 +0000
Message-ID: <306331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306331
X-GitHub-Login: boletus-edulis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. nix build -Lv nixpkgs#pkgsMusl.go

### Build log
https://gist.github.com/boletus-edulis/46dbf01b38acbf51676c905d05e2727e

### Additional context
Discovered while building nixpkgs#pkgsMusl.composefs

```shell
$ nix why-depends --derivation -Lv nixpkgs#pkgsMusl.composefs nixpkgs#pkgsMusl.go
/nix/store/w7mgi4xam4kyiiz58bvjgq3c7mnsa5p1-composefs-1.0.3.drv
└───/nix/store/6lyyw9q6znc8avdzz5w0jxg3wfpjgn1w-go-md2man-2.0.4.drv
    └───/nix/store/g5pyq2n8g9bxav55rdc9xvpcb5na16mh-go-1.22.2.drv
```

I was able to build go with the following diff, but then go-md2man fails to build. But i do not know much about go, so guess this fix is not a fix at all anyway.

```diff
diff --git a/pkgs/development/compilers/go/1.22.nix b/pkgs/development/compilers/go/1.22.nix
index 6a3cfd39203d..333d58f1cd44 100644
--- a/pkgs/development/compilers/go/1.22.nix
+++ b/pkgs/development/compilers/go/1.22.nix
@@ -17,8 +17,7 @@
 }:

 let
-  useGccGoBootstrap = stdenv.buildPlatform.isMusl;
-  goBootstrap = if useGccGoBootstrap then buildPackages.gccgo12 else buildPackages.callPackage ./bootstrap121.nix { };
+  goBootstrap = if stdenv.buildPlatform.isMusl then buildPackages.go_1_21 else buildPackages.callPackage ./bootstrap121.nix { };

   skopeoTest = skopeo.override { buildGoModule = buildGo122Module; };

@@ -115,7 +114,7 @@ stdenv.mkDerivation (finalAttrs: {
   GO386 = "softfloat"; # from Arch: don't assume sse2 on i686
   CGO_ENABLED = 1;

-  GOROOT_BOOTSTRAP = if useGccGoBootstrap then goBootstrap else "${goBootstrap}/share/go";
+  GOROOT_BOOTSTRAP = "${goBootstrap}/share/go";

   buildPhase = ''
     runHook preBuild

```

I can test patches if wanted.

### Notify maintainers
@kalbasit
@Mic92
@zowoq

### Metadata

```shell
$ nix run nixpkgs#nix-info -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.28, NixOS, 24.05 (Uakari), 24.05.20240421.6143fc5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/cc0ribc27c349w1v2anrby7z8kigy5pq-source`
```

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.28, NixOS, 24.05 (Uakari), 24.05.20240421.6143fc5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/cc0ribc27c349w1v2anrby7z8kigy5pq-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/306331
