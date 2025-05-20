From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.whisperx: disable import check for aarch64-linux
Date: Tue, 20 May 2025 07:44:00 +0000
Message-ID: <408986.patch.f16f2b30269d@nixpkgs.nixlore.dev>
In-Reply-To: <408986@nixpkgs.nixlore.dev>
References: <408986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408986/commits/f16f2b30269d88ef45e4aadd94b97380416bb8c6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`onnxruntime` fails to find the logger in sandboxed `aarch64-linux` builds,
and promptly segfaults. As all other builds will check this import, I
doubt this has an effect on package health.

(cherry picked from commit 3de9866a865681e9bbf88eafdd242afd06c36b97)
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
