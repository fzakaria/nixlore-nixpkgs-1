From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tuf: fix failing tests on Darwin
Date: Sat, 17 May 2025 18:12:07 +0000
Message-ID: <408081.patch.29fa27859a63@nixpkgs.nixlore.dev>
In-Reply-To: <408081@nixpkgs.nixlore.dev>
References: <408081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408081/commits/29fa27859a63799bee0af0a7c3226bb9627cd6df
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests require local networking to be enabled.
---
 pkgs/development/python-modules/tuf/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/tuf/default.nix b/pkgs/development/python-modules/tuf/default.nix
index a20a1f10e0cf..a23caeae9827 100644
--- a/pkgs/development/python-modules/tuf/default.nix
+++ b/pkgs/development/python-modules/tuf/default.nix
@@ -6,7 +6,6 @@
   fetchFromGitHub,
   hatchling,
   pytestCheckHook,
-  pythonOlder,
   flit-core,
   requests,
   securesystemslib,
@@ -17,8 +16,6 @@ buildPythonPackage rec {
   version = "6.0.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "theupdateframework";
     repo = "python-tuf";
@@ -39,6 +36,8 @@ buildPythonPackage rec {
     ++ securesystemslib.optional-dependencies.pynacl
     ++ securesystemslib.optional-dependencies.crypto;
 
+  __darwinAllowLocalNetworking = true;
+
   checkInputs = [
     freezegun
   ];
