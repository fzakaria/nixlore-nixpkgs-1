From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.whisperx: disable import check for aarch64-linux
Date: Sat, 17 May 2025 13:19:48 +0000
Message-ID: <407952.patch.3de9866a8656@nixpkgs.nixlore.dev>
In-Reply-To: <407952@nixpkgs.nixlore.dev>
References: <407952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407952/commits/3de9866a865681e9bbf88eafdd242afd06c36b97
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`onnxruntime` fails to find the logger in sandboxed `aarch64-linux` builds,
and promptly segfaults. As all other builds will check this import, I
doubt this has an effect on package health.
---
 pkgs/development/python-modules/whisperx/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/whisperx/default.nix b/pkgs/development/python-modules/whisperx/default.nix
index c97e62afe913..e08506532d80 100644
--- a/pkgs/development/python-modules/whisperx/default.nix
+++ b/pkgs/development/python-modules/whisperx/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -71,7 +72,12 @@ buildPythonPackage rec {
   # This has been updated on main, so we expect this clause to be removed upon the next update.
   pythonRelaxDeps = [ "faster-whisper" ];
 
-  pythonImportsCheck = [ "whisperx" ];
+  # Import check fails due on `aarch64-linux` ONLY in the sandbox due to onnxruntime
+  # not finding its default logger, which then promptly segfaults.
+  # Simply run the import check on every other platform instead.
+  pythonImportsCheck = lib.optionals (
+    !(stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isLinux)
+  ) [ "whisperx" ];
 
   # No tests in repository
   doCheck = false;
