From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "libapparmor: fix build if doCheck = false (e.g. on cross)"
Date: Sat, 26 Apr 2025 09:19:15 +0000
Message-ID: <401980.patch.7c607cf90866@nixpkgs.nixlore.dev>
In-Reply-To: <401980@nixpkgs.nixlore.dev>
References: <401980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401980/commits/7c607cf90866585af0fe5f6def90f85141c01d6f
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 61857a983232bf6f0408ef442cc6f6ebdcc9afd3.
---
 pkgs/by-name/li/libapparmor/package.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/pkgs/by-name/li/libapparmor/package.nix b/pkgs/by-name/li/libapparmor/package.nix
index d9d27fdd6b79..500aa9b45d9c 100644
--- a/pkgs/by-name/li/libapparmor/package.nix
+++ b/pkgs/by-name/li/libapparmor/package.nix
@@ -58,16 +58,6 @@ stdenv.mkDerivation (finalAttrs: {
     ]
     ++ lib.optionals withPython [
       python3Packages.setuptools
-    ]
-    ++ lib.optionals (!finalAttrs.finalPackage.doCheck) [
-      # TODO FIXME This is a super ugly HACK.
-      # perl is required for podchecker.
-      # It is a native build input on native platform because checks are enabled there.
-      # Checks can't be enabled on cross, but moving perl to
-      # nativeCheckInputs causes rebuilds on native compile.
-      # Thus, hacks!
-      # This should just be made unconditional and removed from nativeCheckInputs.
-      perl
     ];
 
   nativeCheckInputs = [
