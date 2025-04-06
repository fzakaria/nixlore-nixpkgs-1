From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] u-config-unwrapped: provide pkg.m4
Date: Sun, 06 Apr 2025 18:23:15 +0000
Message-ID: <396618.patch.31f253b6ec22@nixpkgs.nixlore.dev>
In-Reply-To: <396618@nixpkgs.nixlore.dev>
References: <396618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396618/commits/31f253b6ec22f981f5a23edd5f0fdbe53a95ce91
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/u-/u-config/package.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/u-/u-config/package.nix b/pkgs/by-name/u-/u-config/package.nix
index 504ee171ca2a..580e7e0b9adf 100644
--- a/pkgs/by-name/u-/u-config/package.nix
+++ b/pkgs/by-name/u-/u-config/package.nix
@@ -93,6 +93,12 @@ stdenv.mkDerivation (
       hash = "sha256-7hkgWNsFpMk3x+cdOs7UgwOE8NvR8QM/q6izNHNYEjc=";
     };
 
+    # u-config does not provide its own pkg.m4
+    pkgM4 = fetchurl {
+      url = "https://raw.githubusercontent.com/pkgconf/pkgconf/1d37e711cefe83e6b5393b424af4c94da4e7e9d3/pkg.m4";
+      hash = "sha256-B/kN59rXR4I0wXDdjIW9urklLk2eP8TSxU7ydP83AUE=";
+    };
+
     nativeBuildInputs = [ installShellFiles ];
     nativeInstallCheckInputs = [ versionCheckHook ];
 
@@ -130,6 +136,10 @@ stdenv.mkDerivation (
       installBin ${binary}
       installManPage u-config.1
 
+      # pkg-config-wrapper requires this to be provided by unwrapped package
+      mkdir -p "$out/share/aclocal"
+      ln -s ${finalAttrs.pkgM4} "$out/share/aclocal/pkg.m4"
+
       runHook postInstall
     '';
 
@@ -138,12 +148,17 @@ stdenv.mkDerivation (
     meta = {
       description = "Smaller, simpler, portable pkg-config clone";
       homepage = "https://github.com/skeeto/u-config";
-      license = lib.licenses.unlicense;
+      license = with lib.licenses; [
+        unlicense # u-config
+        gpl2Plus # pkg.m4
+      ];
+
       maintainers = with lib.maintainers; [
         sigmanificient
         marcin-serwin
         mvs
       ];
+
       platforms = lib.platforms.all;
       mainProgram = "pkg-config";
     };
