From: "tarc" <tarcisio.genaro@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] conan: add xcrun to nativeCheckInputs on darwin
Date: Thu, 30 Nov 2023 20:19:57 +0000
Message-ID: <271274.patch.e6fd94c29357@nixpkgs.nixlore.dev>
In-Reply-To: <271274@nixpkgs.nixlore.dev>
References: <271274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271274/commits/e6fd94c293575092de597f30a74714727d0285aa
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add xcbuild.xcrun dependency to nativeCheckInputs of the conan package to fix a building failure on Darwin.

Fixes #271115

(cherry picked from commit c64ff4e4e712a21b100a5f934b7f97bf5ec3db84)
---
 pkgs/development/tools/build-managers/conan/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/tools/build-managers/conan/default.nix b/pkgs/development/tools/build-managers/conan/default.nix
index a0069cdfda5d..eb0c4c9e76c2 100644
--- a/pkgs/development/tools/build-managers/conan/default.nix
+++ b/pkgs/development/tools/build-managers/conan/default.nix
@@ -3,6 +3,7 @@
 , fetchFromGitHub
 , git
 , pkg-config
+, xcbuild
 , python3
 , zlib
 }:
@@ -49,6 +50,8 @@ python3.pkgs.buildPythonApplication rec {
     git
     pkg-config
     zlib
+  ] ++ lib.optionals (stdenv.isDarwin) [
+    xcbuild.xcrun
   ] ++ (with python3.pkgs; [
     mock
     parameterized
