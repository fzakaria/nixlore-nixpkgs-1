From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] python3Packages.nltk.data: access `nltk-data` packages via `passthru`
Date: Thu, 22 May 2025 09:05:00 +0000
Message-ID: <409680.patch.9562488efb1b@nixpkgs.nixlore.dev>
In-Reply-To: <409680@nixpkgs.nixlore.dev>
References: <409680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409680/commits/9562488efb1b8e2d60e60203e9ea752c131cad2c
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nltk/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/nltk/default.nix b/pkgs/development/python-modules/nltk/default.nix
index 30496070153b..55831f7708ae 100644
--- a/pkgs/development/python-modules/nltk/default.nix
+++ b/pkgs/development/python-modules/nltk/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  pkgs,
   fetchPypi,
   buildPythonPackage,
   pythonOlder,
@@ -38,6 +39,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "nltk" ];
 
+  passthru = {
+    data = pkgs.nltk-data;
+  };
+
   meta = with lib; {
     description = "Natural Language Processing ToolKit";
     mainProgram = "nltk";
