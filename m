From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/54] woff2: fix build with CMake 4
Date: Sat, 29 Mar 2025 22:09:36 +0000
Message-ID: <394444.patch.d65ad56f1baa@nixpkgs.nixlore.dev>
In-Reply-To: <394444@nixpkgs.nixlore.dev>
References: <394444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394444/commits/d65ad56f1baa831f3c6c50cebbbb10f828ca1794
X-GitHub-Login: biodranik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/woff2/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/wo/woff2/package.nix b/pkgs/by-name/wo/woff2/package.nix
index b6d15a53a520..bc9e6ec00e6f 100644
--- a/pkgs/by-name/wo/woff2/package.nix
+++ b/pkgs/by-name/wo/woff2/package.nix
@@ -44,6 +44,14 @@ stdenv.mkDerivation rec {
   postPatch = ''
     # without this binaries only get built if shared libs are disable
     sed 's@^if (NOT BUILD_SHARED_LIBS)$@if (TRUE)@g' -i CMakeLists.txt
+
+    # Fix the build with CMake 4.
+    #
+    # See: <https://github.com/google/woff2/issues/183>
+    substituteInPlace CMakeLists.txt \
+      --replace-fail \
+        'cmake_minimum_required(VERSION 2.8.6)' \
+        'cmake_minimum_required(VERSION 3.10)'
   '';
 
   meta = with lib; {
