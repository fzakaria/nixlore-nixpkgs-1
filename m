From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.nanobind: disable checks on x86_64-darwin
Date: Sun, 10 Nov 2024 22:09:48 +0000
Message-ID: <355084.patch.0eb26e77e70c@nixpkgs.nixlore.dev>
In-Reply-To: <355084@nixpkgs.nixlore.dev>
References: <355084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355084/commits/0eb26e77e70c032800ca12f5886057065a1c8ba4
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tensorflow-bin` is not available there, but we want to use the packages
---
 pkgs/development/python-modules/nanobind/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/nanobind/default.nix b/pkgs/development/python-modules/nanobind/default.nix
index 66df98f351bc..f08378fdec68 100644
--- a/pkgs/development/python-modules/nanobind/default.nix
+++ b/pkgs/development/python-modules/nanobind/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   pythonOlder,
@@ -52,6 +53,8 @@ buildPythonPackage rec {
     make -j $NIX_BUILD_CORES
   '';
 
+  # skip testing on platforms disabled for tensorflow-bin
+  doCheck = !(builtins.elem stdenv.hostPlatform.system tensorflow-bin.meta.badPlatforms);
   nativeCheckInputs = [
     pytestCheckHook
     numpy
