From: "Zhong Jianxin" <azuwis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.torchlibrosa: add missing resampy dependency
Date: Tue, 21 Nov 2023 01:32:51 +0000
Message-ID: <268844.patch.de976598869b@nixpkgs.nixlore.dev>
In-Reply-To: <268844@nixpkgs.nixlore.dev>
References: <268844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268844/commits/de976598869b45c28915db0862fc34b710683522
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

librosa 0.10 makes resampy optional, but torchlibrosa needs it to
resample audio.
---
 pkgs/development/python-modules/torchlibrosa/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/torchlibrosa/default.nix b/pkgs/development/python-modules/torchlibrosa/default.nix
index ca8f890c0e62..93c47c69bb15 100644
--- a/pkgs/development/python-modules/torchlibrosa/default.nix
+++ b/pkgs/development/python-modules/torchlibrosa/default.nix
@@ -4,6 +4,7 @@
 , fetchPypi
 , librosa
 , numpy
+, resampy
 , torch
 }:
 
@@ -20,6 +21,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     librosa
     numpy
+    resampy
     torch
   ];
 
