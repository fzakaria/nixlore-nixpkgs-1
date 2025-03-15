From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] buildNpmPackage: restructure with lib.extendMkDerivation
Date: Sat, 15 Mar 2025 10:46:02 +0000
Message-ID: <390099.patch.70ae16e6bff0@nixpkgs.nixlore.dev>
In-Reply-To: <390099@nixpkgs.nixlore.dev>
References: <390099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390099/commits/70ae16e6bff005ab5ab40090a0dae4b92fad6a57
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows using finalAttrs pattern.
---
 .../node/build-npm-package/default.nix              | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/node/build-npm-package/default.nix b/pkgs/build-support/node/build-npm-package/default.nix
index cef4de9f98f7..6e31d2536e15 100644
--- a/pkgs/build-support/node/build-npm-package/default.nix
+++ b/pkgs/build-support/node/build-npm-package/default.nix
@@ -7,6 +7,11 @@
   cctools,
 }@topLevelArgs:
 
+lib.extendMkDerivation {
+  constructDrv = stdenv.mkDerivation;
+
+  extendDrvArgs =
+    finalAttrs:
 {
   name ? "${args.pname}-${args.version}",
   src ? null,
@@ -77,9 +82,7 @@ let
     inherit nodejs;
   };
 in
-stdenv.mkDerivation (
-  args
-  // {
+{
     inherit npmDeps npmBuildScript;
 
     nativeBuildInputs =
@@ -103,5 +106,5 @@ stdenv.mkDerivation (
     meta = (args.meta or { }) // {
       platforms = args.meta.platforms or nodejs.meta.platforms;
     };
-  }
-)
+  };
+}
