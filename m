From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/54] librdf_raptor2: fix build with CMake 4
Date: Sat, 29 Mar 2025 22:09:52 +0000
Message-ID: <394444.patch.6be9bf1bd8f2@nixpkgs.nixlore.dev>
In-Reply-To: <394444@nixpkgs.nixlore.dev>
References: <394444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394444/commits/6be9bf1bd8f2595f3658b53e43fdff9078eff015
X-GitHub-Login: biodranik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: K900 <me@0upti.me>
---
 pkgs/development/libraries/librdf/raptor2.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/libraries/librdf/raptor2.nix b/pkgs/development/libraries/librdf/raptor2.nix
index baad5320b250..a8d63d13125a 100644
--- a/pkgs/development/libraries/librdf/raptor2.nix
+++ b/pkgs/development/libraries/librdf/raptor2.nix
@@ -54,6 +54,16 @@ stdenv.mkDerivation rec {
     libxslt
   ];
 
+  # Fix the build with CMake 4.
+  #
+  # See: <https://github.com/dajobe/raptor/issues/75>
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail \
+        'CMAKE_MINIMUM_REQUIRED(VERSION 2.8.7)' \
+        'CMAKE_MINIMUM_REQUIRED(VERSION 3.10)'
+  '';
+
   meta = {
     description = "RDF Parser Toolkit";
     mainProgram = "rapper";
