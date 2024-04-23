From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] jc: add testVersion
Date: Tue, 23 Apr 2024 15:12:57 +0000
Message-ID: <306307.patch.9c3bfd10fb2b@nixpkgs.nixlore.dev>
In-Reply-To: <306307@nixpkgs.nixlore.dev>
References: <306307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306307/commits/9c3bfd10fb2b83b0da5b7064c50c4f37a3b838e3
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jc/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/jc/default.nix b/pkgs/development/python-modules/jc/default.nix
index 23da7d1ca800..4249630ba496 100644
--- a/pkgs/development/python-modules/jc/default.nix
+++ b/pkgs/development/python-modules/jc/default.nix
@@ -10,6 +10,8 @@
   pygments,
   pytestCheckHook,
   pythonOlder,
+  testers,
+  jc,
 }:
 
 buildPythonPackage rec {
@@ -50,6 +52,8 @@ buildPythonPackage rec {
   # tests require timezone to set America/Los_Angeles
   doCheck = false;
 
+  passthru.tests.version = testers.testVersion { package = jc; };
+
   meta = with lib; {
     description = "This tool serializes the output of popular command line tools and filetypes to structured JSON output";
     homepage = "https://github.com/kellyjonbrazil/jc";
