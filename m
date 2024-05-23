From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] level-zero: 1.16.15 -> 1.17.2, add key packages to passthru.tests
Date: Thu, 23 May 2024 12:00:26 +0000
Message-ID: <313963.patch.97e008283acb@nixpkgs.nixlore.dev>
In-Reply-To: <313963@nixpkgs.nixlore.dev>
References: <313963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313963/commits/97e008283acb1e5bbcccc8187c3d18cb8eaed8ab
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/oneapi-src/level-zero/compare/refs/tags/v1.16.15...v1.17.2

Changelog: https://github.com/oneapi-src/level-zero/blob/v1.17.2/CHANGELOG.md
---
 pkgs/development/libraries/level-zero/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/level-zero/default.nix b/pkgs/development/libraries/level-zero/default.nix
index a098a0ea5b6b..c59822a32308 100644
--- a/pkgs/development/libraries/level-zero/default.nix
+++ b/pkgs/development/libraries/level-zero/default.nix
@@ -3,6 +3,8 @@
 , cmake
 , fetchFromGitHub
 , fmt_9
+, intel-compute-runtime
+, openvino
 , spdlog
 , stdenv
 , substituteAll
@@ -10,13 +12,13 @@
 
 stdenv.mkDerivation rec {
   pname = "level-zero";
-  version = "1.16.15";
+  version = "1.17.2";
 
   src = fetchFromGitHub {
     owner = "oneapi-src";
     repo = "level-zero";
     rev = "refs/tags/v${version}";
-    hash = "sha256-J+XIqaV1ThD0RqqcyIkzvTWCkIztjkHzGzUbj0qojJs=";
+    hash = "sha256-ha/xpp+scLau+cTIyixwo8TgAJrb2DVboGDPWibxb08=";
   };
 
   patches = [
@@ -34,6 +36,10 @@ stdenv.mkDerivation rec {
     addOpenGLRunpath $out/lib/libze_loader.so
   '';
 
+  passthru.tests = {
+    inherit intel-compute-runtime openvino;
+  };
+
   meta = with lib; {
     description = "oneAPI Level Zero Specification Headers and Loader";
     homepage = "https://github.com/oneapi-src/level-zero";
