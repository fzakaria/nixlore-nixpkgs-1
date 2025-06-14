From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.orbax-checkpoint: 0.11.15 -> 0.11.15
Date: Sat, 14 Jun 2025 07:42:16 +0000
Message-ID: <416626.patch.c6eed59378dc@nixpkgs.nixlore.dev>
In-Reply-To: <416626@nixpkgs.nixlore.dev>
References: <416626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416626/commits/c6eed59378dc4fbc12488696554af88ffcc39ffd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/google/orbax/blob/v0.11.15/checkpoint/CHANGELOG.md
---
 .../orbax-checkpoint/default.nix              | 28 +++++++------------
 1 file changed, 10 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/orbax-checkpoint/default.nix b/pkgs/development/python-modules/orbax-checkpoint/default.nix
index 37a4c014b7b2..03e8a1159b5a 100644
--- a/pkgs/development/python-modules/orbax-checkpoint/default.nix
+++ b/pkgs/development/python-modules/orbax-checkpoint/default.nix
@@ -2,35 +2,29 @@
   lib,
   stdenv,
   absl-py,
+  aiofiles,
   buildPythonPackage,
+  chex,
+  etils,
   fetchFromGitHub,
-
-  # build-system
   flit-core,
-
-  # dependencies
-  etils,
+  google-cloud-logging,
   humanize,
   importlib-resources,
   jax,
+  mock,
   msgpack,
   nest-asyncio,
   numpy,
+  optax,
+  portpicker,
   protobuf,
+  pytest-xdist,
+  pytestCheckHook,
   pyyaml,
   simplejson,
   tensorstore,
   typing-extensions,
-
-  # tests
-  aiofiles,
-  chex,
-  google-cloud-logging,
-  mock,
-  optax,
-  portpicker,
-  pytest-xdist,
-  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -49,9 +43,7 @@ buildPythonPackage rec {
 
   build-system = [ flit-core ];
 
-  pythonRelaxDeps = [
-    "jax"
-  ];
+  pythonRelaxDeps = [ "jax" ];
 
   dependencies = [
     absl-py
