From: "summersamara" <summersamara@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.process-tests: optional ignore_case param to wait_for_strings
Date: Wed, 03 Jul 2024 14:05:00 +0000
Message-ID: <324348.patch.e5d13765ec9c@nixpkgs.nixlore.dev>
In-Reply-To: <324348@nixpkgs.nixlore.dev>
References: <324348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324348/commits/e5d13765ec9c1b0ddb3841ff897c380f6bbf7f13
X-GitHub-Login: summersamara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR: https://github.com/ionelmc/python-process-tests/pull/7

Co-authored-by: Kerstin <kerstin@erictapen.name>
---
 .../development/python-modules/process-tests/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/process-tests/default.nix b/pkgs/development/python-modules/process-tests/default.nix
index 99ed394c1ffd..3f557c8de242 100644
--- a/pkgs/development/python-modules/process-tests/default.nix
+++ b/pkgs/development/python-modules/process-tests/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  fetchpatch,
   setuptools,
 }:
 
@@ -15,6 +16,14 @@ buildPythonPackage rec {
     hash = "sha256-5dV96nFhJR6RytuEvz7MhSdfsSH9R45Xn4AHd7HUJL0=";
   };
 
+  patches = [
+    (fetchpatch {
+      # Add optional ignore_case param to wait_for_strings
+      url = "https://github.com/ionelmc/python-process-tests/commit/236c3e83722a36eddb4abb111a2fcceb49cc9ab7.patch";
+      hash = "sha256-LbLaDXHbywvsq++lklNiLw8u0USuiEpuxzpNMhXBWtE=";
+    })
+  ];
+
   nativeBuildInputs = [ setuptools ];
 
   # No tests
