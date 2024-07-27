From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] onnxruntime: pin to flatbuffers_23
Date: Sat, 27 Jul 2024 13:26:06 +0000
Message-ID: <330416.patch.8b5d036655e4@nixpkgs.nixlore.dev>
In-Reply-To: <330416@nixpkgs.nixlore.dev>
References: <330416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330416/commits/8b5d036655e42f6c2b5f53925f9cc666140c8b50
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Onnxruntime has hard asserts on major, minor and patch version of
flatbuffers.
---
 pkgs/development/libraries/onnxruntime/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
index 6297488d491a..4eef69d925ee 100644
--- a/pkgs/development/libraries/onnxruntime/default.nix
+++ b/pkgs/development/libraries/onnxruntime/default.nix
@@ -2,13 +2,12 @@
 , stdenv
 , lib
 , fetchFromGitHub
-, fetchpatch
 , Foundation
 , abseil-cpp
 , cmake
 , cpuinfo
 , eigen
-, flatbuffers
+, flatbuffers_23
 , gbenchmark
 , glibcLocales
 , gtest
@@ -184,7 +183,7 @@ effectiveStdenv.mkDerivation rec {
     "-DFETCHCONTENT_QUIET=OFF"
     "-DFETCHCONTENT_SOURCE_DIR_ABSEIL_CPP=${abseil-cpp.src}"
     "-DFETCHCONTENT_SOURCE_DIR_DATE=${howard-hinnant-date}"
-    "-DFETCHCONTENT_SOURCE_DIR_FLATBUFFERS=${flatbuffers.src}"
+    "-DFETCHCONTENT_SOURCE_DIR_FLATBUFFERS=${flatbuffers_23.src}"
     "-DFETCHCONTENT_SOURCE_DIR_GOOGLETEST=${gtest.src}"
     "-DFETCHCONTENT_SOURCE_DIR_GOOGLE_NSYNC=${nsync.src}"
     "-DFETCHCONTENT_SOURCE_DIR_MP11=${mp11}"
