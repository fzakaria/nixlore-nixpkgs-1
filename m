From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jsonpath-ng: temporary use setuptools format
Date: Wed, 02 Jul 2025 02:10:32 +0000
Message-ID: <421669.patch.09c2fdee848c@nixpkgs.nixlore.dev>
In-Reply-To: <421669@nixpkgs.nixlore.dev>
References: <421669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421669/commits/09c2fdee848cfbc59c6acfd39ea64cb085af7a77
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Too many rebuilds to merge this to master otherwise, but should be
updated to use the PEP517 build system.
---
 pkgs/development/python-modules/jsonpath-ng/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/jsonpath-ng/default.nix b/pkgs/development/python-modules/jsonpath-ng/default.nix
index 8b9e86e462a2..9bc38a979f78 100644
--- a/pkgs/development/python-modules/jsonpath-ng/default.nix
+++ b/pkgs/development/python-modules/jsonpath-ng/default.nix
@@ -11,6 +11,8 @@
 buildPythonPackage rec {
   pname = "jsonpath-ng";
   version = "1.7.0";
+  format = "setuptools";
+  # TODO: typo; change to pyproject = true;
   pypropject = true;
 
   disabled = pythonOlder "3.8";
