From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.nanobind: disable check phase by default
Date: Wed, 26 Mar 2025 00:26:38 +0000
Message-ID: <393250.patch.dca06b8c2c3d@nixpkgs.nixlore.dev>
In-Reply-To: <393250@nixpkgs.nixlore.dev>
References: <393250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393250/commits/dca06b8c2c3d4a626cee8b4792a5a291405b09f6
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nanobind/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/nanobind/default.nix b/pkgs/development/python-modules/nanobind/default.nix
index 992ff08227a7..6f562525b0b1 100644
--- a/pkgs/development/python-modules/nanobind/default.nix
+++ b/pkgs/development/python-modules/nanobind/default.nix
@@ -22,6 +22,8 @@
   tensorflow-bin,
   jax,
   jaxlib,
+
+  nanobind,
 }:
 buildPythonPackage rec {
   pname = "nanobind";
@@ -49,6 +51,11 @@ buildPythonPackage rec {
 
   dontUseCmakeBuildDir = true;
 
+  # nanobind check requires heavy dependencies such as tensorflow
+  # which are less than ideal to be imported in children packages that
+  # use it as build-system parameter.
+  doCheck = false;
+
   preCheck = ''
     # TODO: added 2.2.0, re-enable on next bump
     # https://github.com/wjakob/nanobind/issues/754
@@ -74,6 +81,10 @@ buildPythonPackage rec {
       jaxlib
     ];
 
+  passthru.tests = {
+    pytest = nanobind.overridePythonAttrs { doCheck = true; };
+  };
+
   meta = {
     homepage = "https://github.com/wjakob/nanobind";
     changelog = "https://github.com/wjakob/nanobind/blob/${src.tag}/docs/changelog.rst";
