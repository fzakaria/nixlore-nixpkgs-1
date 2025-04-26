From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libapparmor: fix build if doCheck = false (e.g. on cross)
Date: Sat, 26 Apr 2025 14:31:57 +0000
Message-ID: <402049.patch.61857a983232@nixpkgs.nixlore.dev>
In-Reply-To: <402049@nixpkgs.nixlore.dev>
References: <402049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402049/commits/61857a983232bf6f0408ef442cc6f6ebdcc9afd3
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a HACK. The correct fix is #401980,
but causes rebuilds and therefore is unsuitable for staging-next.
---
 pkgs/by-name/li/libapparmor/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/li/libapparmor/package.nix b/pkgs/by-name/li/libapparmor/package.nix
index 500aa9b45d9c..d9d27fdd6b79 100644
--- a/pkgs/by-name/li/libapparmor/package.nix
+++ b/pkgs/by-name/li/libapparmor/package.nix
@@ -58,6 +58,16 @@ stdenv.mkDerivation (finalAttrs: {
     ]
     ++ lib.optionals withPython [
       python3Packages.setuptools
+    ]
+    ++ lib.optionals (!finalAttrs.finalPackage.doCheck) [
+      # TODO FIXME This is a super ugly HACK.
+      # perl is required for podchecker.
+      # It is a native build input on native platform because checks are enabled there.
+      # Checks can't be enabled on cross, but moving perl to
+      # nativeCheckInputs causes rebuilds on native compile.
+      # Thus, hacks!
+      # This should just be made unconditional and removed from nativeCheckInputs.
+      perl
     ];
 
   nativeCheckInputs = [
