From: "AlexandreTunstall" <AlexandreTunstall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: Fix building with clang
Date: Tue, 02 Apr 2024 20:30:09 +0000
Message-ID: <300836.c2033037167@nixpkgs.nixlore.dev>
In-Reply-To: <300836@nixpkgs.nixlore.dev>
References: <300836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300836#issuecomment-2033037167
X-GitHub-Login: AlexandreTunstall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a go at setting the Make variables, but I couldn't get it to work.

LLD gives a mysterious "error: attempted static link of dynamic object" error when trying to link a relocatable object.

Patch (applied on top of this PR's branch)

```patch
diff --git a/pkgs/os-specific/linux/busybox/default.nix b/pkgs/os-specific/linux/busybox/default.nix
index 8a6c4632e425..12bcec1e9da8 100644
--- a/pkgs/os-specific/linux/busybox/default.nix
+++ b/pkgs/os-specific/linux/busybox/default.nix
@@ -75,7 +75,7 @@ stdenv.mkDerivation rec {
       url = "https://git.alpinelinux.org/aports/plain/main/busybox/0002-nslookup-sanitize-all-printed-strings-with-printable.patch?id=ed92963eb55bbc8d938097b9ccb3e221a94653f4";
       sha256 = "sha256-vl1wPbsHtXY9naajjnTicQ7Uj3N+EQ8pRNnrdsiow+w=";
     })
-  ] ++ lib.optional (!stdenv.cc.isGNU) ./replace-gcc-with-cc.patch;
+  ];
 
   separateDebugInfo = true;
 
@@ -83,7 +83,7 @@ stdenv.mkDerivation rec {
 
   configurePhase = ''
     export KCONFIG_NOTIMESTAMP=1
-    make ${if enableMinimal then "allnoconfig" else "defconfig"}
+    make $makeFlags ${if enableMinimal then "allnoconfig" else "defconfig"}
 
     ${configParser}
 
@@ -129,16 +129,21 @@ stdenv.mkDerivation rec {
     ${libcConfig}
     EOF
 
-    make oldconfig
+    make $makeFlags oldconfig
 
     runHook postConfigure
   '';
 
   postConfigure = lib.optionalString (useMusl && stdenv.hostPlatform.libc != "musl") ''
-    makeFlagsArray+=("CC=${stdenv.cc.targetPrefix}cc -isystem ${musl.dev}/include -B${musl}/lib -L${musl}/lib")
+    makeFlagsArray+=("-isystem ${musl.dev}/include -B${musl}/lib -L${musl}/lib")
   '';
 
-  makeFlags = [ "SKIP_STRIP=y" ];
+  makeFlags = [
+    "SKIP_STRIP=y"
+    "CC=${stdenv.cc.targetPrefix}cc"
+    "HOSTCC=${buildPackages.stdenv.cc.targetPrefix}cc"
+    "HOSTCXX=${buildPackages.stdenv.cc.targetPrefix}c++"
+  ];
 
   postInstall = ''
     sed -e '
```
