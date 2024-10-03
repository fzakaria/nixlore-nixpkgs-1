From: "David Hummel" <6109326+hummeltech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] SCons: Add patch for aarch64-darwin
Date: Thu, 03 Oct 2024 16:28:21 +0000
Message-ID: <346207.patch.d9109f5cef9f@nixpkgs.nixlore.dev>
In-Reply-To: <346207@nixpkgs.nixlore.dev>
References: <346207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346207/commits/d9109f5cef9f505df0e32f50f435e69fbbd679e5
X-GitHub-Login: hummeltech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scons/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sc/scons/package.nix b/pkgs/by-name/sc/scons/package.nix
index 8ebc736097b0..75db18b8719b 100644
--- a/pkgs/by-name/sc/scons/package.nix
+++ b/pkgs/by-name/sc/scons/package.nix
@@ -1,4 +1,4 @@
-{ lib, fetchFromGitHub, python3Packages }:
+{ lib, fetchFromGitHub, fetchpatch, python3Packages }:
 python3Packages.buildPythonApplication rec {
   pname = "scons";
   version = "4.7.0";
@@ -15,6 +15,12 @@ python3Packages.buildPythonApplication rec {
   patches = [
     ./env.patch
     ./no-man-pages.patch
+    # https://github.com/SCons/scons/pull/4603
+    (fetchpatch {
+      name = "etc_paths.d.patch";
+      url = "https://github.com/SCons/scons/commit/2d5e3a40a613225b329776ab9dbd9abcd2d24222.patch";
+      hash = "sha256-N1xQOvsPTi7a2maEZJQVu6vJ9AoWMqDOsScXHp9KuXI=";
+    })
   ];
 
   build-system = [
