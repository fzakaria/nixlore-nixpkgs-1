From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.piper-phonemize: fix aarch64-linux build
Date: Sat, 17 May 2025 12:59:09 +0000
Message-ID: <407944.patch.3e314101b8f8@nixpkgs.nixlore.dev>
In-Reply-To: <407944@nixpkgs.nixlore.dev>
References: <407944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407944/commits/3e314101b8f8a19a53c3ba05da275859756e212a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While in the sandbox calls into onnxruntime lead to a coredump.

(cherry picked from commit 5cb66f8889e77a2f0fa26cb1890e9aaf65871420)
---
 pkgs/development/python-modules/piper-phonemize/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/piper-phonemize/default.nix b/pkgs/development/python-modules/piper-phonemize/default.nix
index 9b8f929b4ea5..91e9380b899e 100644
--- a/pkgs/development/python-modules/piper-phonemize/default.nix
+++ b/pkgs/development/python-modules/piper-phonemize/default.nix
@@ -1,4 +1,6 @@
 {
+  lib,
+  stdenv,
   buildPythonPackage,
   onnxruntime-native,
   piper-phonemize-native,
@@ -21,7 +23,8 @@ buildPythonPackage {
     piper-phonemize-native.espeak-ng
   ];
 
-  pythonImportsCheck = [ "piper_phonemize" ];
+  # coredump in onnxruntime::logging::Logger& onnxruntime::logging::LoggingManager::DefaultLogger()
+  pythonImportsCheck = lib.optionals stdenv.hostPlatform.isx86 [ "piper_phonemize" ];
 
   # no tests
   doCheck = false;
