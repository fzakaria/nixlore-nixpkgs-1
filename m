From: "Bryan Lai" <bryanlais@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nautilus-typeahead: warn if version mismatch
Date: Mon, 19 Aug 2024 10:03:39 +0000
Message-ID: <335779.patch.fc8c822963e9@nixpkgs.nixlore.dev>
In-Reply-To: <335779@nixpkgs.nixlore.dev>
References: <335779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335779/commits/fc8c822963e9436e349de6ef1e4604fc74b65f92
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... between the AUR patch and the Nixpkgs Nautilus
---
 pkgs/by-name/na/nautilus-typeahead/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/na/nautilus-typeahead/package.nix b/pkgs/by-name/na/nautilus-typeahead/package.nix
index acc8b93d69a6..4e07c2d856f0 100644
--- a/pkgs/by-name/na/nautilus-typeahead/package.nix
+++ b/pkgs/by-name/na/nautilus-typeahead/package.nix
@@ -10,6 +10,7 @@ nautilus.overrideAttrs (
     patches ? [ ],
     passthru ? { },
     meta ? { },
+    version ? "",
     ...
   }:
   {
@@ -19,6 +20,16 @@ nautilus.overrideAttrs (
       typeaheadPatch = (callPackage ./patch.nix { });
     };
 
+    version =
+      let
+        inherit (finalAttrs.passthru.typeaheadPatch) pkgver;
+      in
+      lib.warnIf (pkgver != version) ''
+        ${finalAttrs.pname}: Nautilus version for the AUR patch "${pkgver}"
+        is not the same as Nixpkgs Nautilus version "${version}"!
+        This may lead to patch failures.
+      '' version;
+
     patches = [ finalAttrs.passthru.typeaheadPatch ] ++ patches;
 
     meta = meta // {
