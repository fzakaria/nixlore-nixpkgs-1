From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.chex: 0.1.88 -> 0.1.89
Date: Tue, 25 Feb 2025 17:35:04 +0000
Message-ID: <385067.patch.816609a2b737@nixpkgs.nixlore.dev>
In-Reply-To: <385067@nixpkgs.nixlore.dev>
References: <385067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385067/commits/816609a2b7372724cb6c11bcc34c6dc0823e7b16
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/deepmind/chex/compare/refs/tags/v0.1.88...v0.1.89

Changelog: https://github.com/google-deepmind/chex/releases/tag/v0.1.89
---
 pkgs/development/python-modules/chex/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/chex/default.nix b/pkgs/development/python-modules/chex/default.nix
index d312d1114e28..8031710aad91 100644
--- a/pkgs/development/python-modules/chex/default.nix
+++ b/pkgs/development/python-modules/chex/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage rec {
   pname = "chex";
-  version = "0.1.88";
+  version = "0.1.89";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "deepmind";
     repo = "chex";
     tag = "v${version}";
-    hash = "sha256-umRq+FZwyx1hz839ZibRTEFKjbBugrfUJuE8PagjqI4=";
+    hash = "sha256-eTEfmbpmwtCuphtOq0iHUT8zGfyQ4/aUorL4FQwcKBw=";
   };
 
   build-system = [ setuptools ];
@@ -52,11 +52,6 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  # AttributeError: module 'unittest' has no attribute 'makeSuite'
-  # https://github.com/google-deepmind/chex/issues/371
-  # TODO: re-enable at next release
-  doCheck = pythonOlder "3.13";
-
   meta = {
     description = "Library of utilities for helping to write reliable JAX code";
     homepage = "https://github.com/deepmind/chex";
