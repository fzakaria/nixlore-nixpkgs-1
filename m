From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.vat-moss: disable
Date: Sat, 17 May 2025 11:07:22 +0000
Message-ID: <407890.patch.6fc2efa54e5e@nixpkgs.nixlore.dev>
In-Reply-To: <407890@nixpkgs.nixlore.dev>
References: <407890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407890/commits/6fc2efa54e5e4c8f307fb35543a07310c55f96a9
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uses the dead and removed cgi battery.
---
 pkgs/development/python-modules/vat-moss/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/vat-moss/default.nix b/pkgs/development/python-modules/vat-moss/default.nix
index a3fba68a65c0..4971df9abbdb 100644
--- a/pkgs/development/python-modules/vat-moss/default.nix
+++ b/pkgs/development/python-modules/vat-moss/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   fetchpatch,
+  pythonAtLeast,
   pytestCheckHook,
 }:
 
@@ -11,6 +12,9 @@ buildPythonPackage rec {
   version = "0.11.0";
   format = "setuptools";
 
+  # uses the removed cgi battery
+  disabled = pythonAtLeast "3.13";
+
   src = fetchFromGitHub {
     owner = "raphaelm";
     repo = "vat_moss-python";
