From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] astal: fix update script
Date: Fri, 23 May 2025 19:15:27 +0000
Message-ID: <410270.patch.24547f93bdef@nixpkgs.nixlore.dev>
In-Reply-To: <410270@nixpkgs.nixlore.dev>
References: <410270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410270/commits/24547f93bdeff4b427921b6df29407bb45e28bb0
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/astal/source.nix | 55 +++++++++++----------
 1 file changed, 29 insertions(+), 26 deletions(-)

diff --git a/pkgs/development/libraries/astal/source.nix b/pkgs/development/libraries/astal/source.nix
index 29fd220716d1..f3a324e1b5ee 100644
--- a/pkgs/development/libraries/astal/source.nix
+++ b/pkgs/development/libraries/astal/source.nix
@@ -3,31 +3,34 @@
   nix-update-script,
   fetchFromGitHub,
 }:
-(fetchFromGitHub {
-  owner = "Aylur";
-  repo = "astal";
-  rev = "dc0e5d37abe9424c53dcbd2506a4886ffee6296e";
-  hash = "sha256-5WgfJAeBpxiKbTR/gJvxrGYfqQRge5aUDcGKmU1YZ1Q=";
-}).overrideAttrs
-  (
-    final: prev: {
-      name = "${final.pname}-${final.version}"; # fetchFromGitHub already defines name
-      pname = "astal-source";
-      version = "0-unstable-2025-03-21";
+let
+  originalDrv = fetchFromGitHub {
+    owner = "Aylur";
+    repo = "astal";
+    rev = "dc0e5d37abe9424c53dcbd2506a4886ffee6296e";
+    hash = "sha256-5WgfJAeBpxiKbTR/gJvxrGYfqQRge5aUDcGKmU1YZ1Q=";
+  };
+in
+originalDrv.overrideAttrs (
+  final: prev: {
+    name = "${final.pname}-${final.version}"; # fetchFromGitHub already defines name
+    pname = "astal-source";
+    version = "0-unstable-2025-03-21";
 
-      meta = prev.meta // {
-        description = "Building blocks for creating custom desktop shells (source)";
-        longDescription = ''
-          Please don't use this package directly, use one of subpackages in
-          `astal` namespace. This package is just a `fetchFromGitHub`, which is
-          reused between all subpackages.
-        '';
-        maintainers = with lib.maintainers; [ perchun ];
-        platforms = lib.platforms.linux;
-      };
+    meta = prev.meta // {
+      description = "Building blocks for creating custom desktop shells (source)";
+      longDescription = ''
+        Please don't use this package directly, use one of subpackages in
+        `astal` namespace. This package is just a `fetchFromGitHub`, which is
+        reused between all subpackages.
+      '';
+      maintainers = with lib.maintainers; [ perchun ];
+      platforms = lib.platforms.linux;
+    };
 
-      passthru = prev.passthru // {
-        updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
-      };
-    }
-  )
+    passthru = prev.passthru // {
+      updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+      src = originalDrv;
+    };
+  }
+)
