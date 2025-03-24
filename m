From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnf5: 5.2.11.0 -> 5.2.12.0
Date: Mon, 24 Mar 2025 15:39:18 +0000
Message-ID: <392745.patch.10ae32b3e6eb@nixpkgs.nixlore.dev>
In-Reply-To: <392745@nixpkgs.nixlore.dev>
References: <392745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392745/commits/10ae32b3e6eb811b377bfc3ab6517a97ec4f3158
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/dn/dnf5/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/dn/dnf5/package.nix b/pkgs/by-name/dn/dnf5/package.nix
index 88eaea6c5185..ee3c31feb368 100644
--- a/pkgs/by-name/dn/dnf5/package.nix
+++ b/pkgs/by-name/dn/dnf5/package.nix
@@ -34,7 +34,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dnf5";
-  version = "5.2.11.0";
+  version = "5.2.12.0";
 
   outputs = [
     "out"
@@ -45,18 +45,9 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "rpm-software-management";
     repo = "dnf5";
     tag = finalAttrs.version;
-    hash = "sha256-89zJ2ORHPqy6qgmMdOSyPEcgxtEYE4CPnmRp7FfNj8Y=";
+    hash = "sha256-r5bZgcnY7O1U28tkSnSJur3/Z/llabGe7mlIMA8ZGls=";
   };
 
-  patches = [
-    # Only define systemd constants when WITH_SYSTEMD is enabled
-    (fetchpatch {
-      name = "0001-offline-only-define-systemd-constants.patch";
-      url = "https://github.com/rpm-software-management/dnf5/commit/f75894eea0892917d80e8f0bf3f9f6c8db0ac400.patch";
-      hash = "sha256-4eBeBTzhOTUDtiOlfiddh7gJ8AoiMty4FSTlLtdymos=";
-    })
-  ];
-
   nativeBuildInputs =
     [
       cmake
