From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.mobly: disable failing tests on darwin
Date: Sat, 02 Nov 2024 17:50:52 +0000
Message-ID: <353181.patch.846b85f734a4@nixpkgs.nixlore.dev>
In-Reply-To: <353181@nixpkgs.nixlore.dev>
References: <353181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353181/commits/846b85f734a46d7f6770cfe93327a6adacf951fc
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These tests want to access pgrep, which is in /usr/bin, but the sandbox
has no permission to acccess it.
---
 pkgs/development/python-modules/mobly/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/mobly/default.nix b/pkgs/development/python-modules/mobly/default.nix
index dc76a6d6ea09..c4d400cae107 100644
--- a/pkgs/development/python-modules/mobly/default.nix
+++ b/pkgs/development/python-modules/mobly/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -47,6 +48,13 @@ buildPythonPackage rec {
     pytz
   ];
 
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
+    # cannot access /usr/bin/pgrep from the sandbox
+    "test_stop_standing_subproc"
+    "test_stop_standing_subproc_and_descendants"
+    "test_stop_standing_subproc_without_pipe"
+  ];
+
   __darwinAllowLocalNetworking = true;
 
   meta = with lib; {
