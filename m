From: "Cal Courtney" <calthejuggler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins.obs-livesplit-one: 0.4.1 -> 0.5.3
Date: Sat, 12 Dec 2026 11:10:32 +0000
Message-ID: <601252.patch.a9672ad7c818@nixpkgs.nixlore.dev>
In-Reply-To: <601252@nixpkgs.nixlore.dev>
References: <601252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601252/commits/a9672ad7c8189d4ecde4ab48db8e6f84d3d9a4b8
X-GitHub-Login: calthejuggler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/LiveSplit/obs-livesplit-one/releases/tag/v0.5.3
Diff: https://github.com/LiveSplit/obs-livesplit-one/compare/v0.4.1...v0.5.3
Assisted-by: Claude Code (claude-opus-5-5)
---
 .../obs-studio/plugins/obs-livesplit-one/package.nix      | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-livesplit-one/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-livesplit-one/package.nix
index b5c5dac6d8d1..6cc2b234fbde 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-livesplit-one/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-livesplit-one/package.nix
@@ -2,6 +2,7 @@
   lib,
   fetchFromGitHub,
   rustPlatform,
+  aws-lc,
   cmake,
   fontconfig,
   obs-studio,
@@ -11,7 +12,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "obs-livesplit-one";
-  version = "0.4.1";
+  version = "0.5.3";
 
   __structuredAttrs = true;
 
@@ -19,16 +20,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "LiveSplit";
     repo = "obs-livesplit-one";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4Ar4ChSl226BVFyAnqpWDLxsZF63bxl++sWD+6aENW8=";
+    hash = "sha256-yK2o3W2rwalPbmPOiB4M6tuBBSxl9ztaWqvUqeoTqVg=";
   };
 
-  cargoHash = "sha256-e0FDa72vzRb5AMVmtkvAkiQ5GUXsq0LekqF+wDYDsr8=";
+  cargoHash = "sha256-a3G/3R+Y5EPf0Gf40U2/Iehbqvsf6KzD2Vv/zqF/h/k=";
 
   nativeBuildInputs = [
     cmake
     pkg-config
   ];
   buildInputs = [
+    aws-lc
     fontconfig
     obs-studio
   ];
