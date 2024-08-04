From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsa-firmware: fix building with llvm
Date: Sun, 04 Aug 2024 04:58:37 +0000
Message-ID: <332147.c2267332461@nixpkgs.nixlore.dev>
In-Reply-To: <332147@nixpkgs.nixlore.dev>
References: <332147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332147#issuecomment-2267332461
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
diff --git a/pkgs/by-name/al/alsa-firmware/package.nix b/pkgs/by-name/al/alsa-firmware/package.nix
index b4f4705260b8..5533dcbc6c9c 100644
--- a/pkgs/by-name/al/alsa-firmware/package.nix
+++ b/pkgs/by-name/al/alsa-firmware/package.nix
@@ -28,7 +28,10 @@ stdenv.mkDerivation rec {
 
   configureFlags = [ "--with-hotplug-dir=$(out)/lib/firmware" ];
 
-  depsBuildBuild = lib.optional (stdenv.buildPlatform == stdenv.hostPlatform) buildPackages.stdenv.cc;
+  depsBuildBuild = lib.optional (
+    stdenv.buildPlatform != stdenv.hostPlatform
+    || stdenv.buildPlatform.isAarch64
+    ) buildPackages.stdenv.cc;
 
   dontStrip = true;
 
```
This seems to work for:
- `nix build --file . {,pkgsLLVM.,pkgsMusl.,pkgsCross.aarch64-multiplatform.}alsa-firmware -L --system x86_64-linux --print-out-paths`
- `nix build --file . {,pkgsLLVM.,pkgsMusl.,pkgsCross.gnu64.}alsa-firmware -L --system aarch64-linux --print-out-paths`
