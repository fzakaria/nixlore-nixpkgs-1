From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/76] python311Packages.pysolcast: propagate anyconfig
Date: Mon, 27 Nov 2023 18:27:24 +0000
Message-ID: <270457.patch.eac5cfb0b38a@nixpkgs.nixlore.dev>
In-Reply-To: <270457@nixpkgs.nixlore.dev>
References: <270457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270457/commits/eac5cfb0b38a8066086d350fa3d4d9d3d3ca66e0
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checking runtime dependencies for pysolcast-2.0.0-py3-none-any.whl
  - anyconfig not installed
---
 pkgs/development/python-modules/pysolcast/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pysolcast/default.nix b/pkgs/development/python-modules/pysolcast/default.nix
index f4121a53e794..5e740e78e6a8 100644
--- a/pkgs/development/python-modules/pysolcast/default.nix
+++ b/pkgs/development/python-modules/pysolcast/default.nix
@@ -1,4 +1,5 @@
 { lib
+, anyconfig
 , buildPythonPackage
 , fetchFromGitHub
 , isodate
@@ -29,6 +30,7 @@ buildPythonPackage rec {
   ];
 
   propagatedBuildInputs = [
+    anyconfig
     isodate
     pyyaml
     requests
