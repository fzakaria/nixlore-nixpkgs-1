From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.jaxtyping: 0.2.36 -> 0.2.37
Date: Mon, 27 Jan 2025 13:31:54 +0000
Message-ID: <377307.patch.4a6ee7e08b83@nixpkgs.nixlore.dev>
In-Reply-To: <377307@nixpkgs.nixlore.dev>
References: <377307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377307/commits/4a6ee7e08b839b51f0c164dbb8489f8feb22a11f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google/jaxtyping/compare/refs/tags/v0.2.36...v0.2.37

Changelog: https://github.com/patrick-kidger/jaxtyping/releases/tag/v0.2.37
---
 pkgs/development/python-modules/jaxtyping/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jaxtyping/default.nix b/pkgs/development/python-modules/jaxtyping/default.nix
index 01d06d31eb12..f29fa882b578 100644
--- a/pkgs/development/python-modules/jaxtyping/default.nix
+++ b/pkgs/development/python-modules/jaxtyping/default.nix
@@ -6,6 +6,9 @@
   # build-system
   hatchling,
 
+  # dependencies
+  wadler-lindig,
+
   # tests
   cloudpickle,
   equinox,
@@ -20,18 +23,22 @@
 let
   self = buildPythonPackage rec {
     pname = "jaxtyping";
-    version = "0.2.36";
+    version = "0.2.37";
     pyproject = true;
 
     src = fetchFromGitHub {
       owner = "google";
       repo = "jaxtyping";
       tag = "v${version}";
-      hash = "sha256-TXhHh6Nka9TOnfFPaNyHmLdTkhzyFEY0mLSfoDf9KQc=";
+      hash = "sha256-0a/9TSQW/k5kuucHoSUhLtRk9k+5ycbI/g6V1id3v28=";
     };
 
     build-system = [ hatchling ];
 
+    dependencies = [
+      wadler-lindig
+    ];
+
     pythonImportsCheck = [ "jaxtyping" ];
 
     nativeCheckInputs = [
