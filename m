From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.pgsanity: fix build
Date: Sat, 09 Nov 2024 13:47:15 +0000
Message-ID: <354774.patch.67fa71469a6b@nixpkgs.nixlore.dev>
In-Reply-To: <354774@nixpkgs.nixlore.dev>
References: <354774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354774/commits/67fa71469a6b9c0675fb27b32be32b3e5d023bbf
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests are located in test/, make unittest pick them up.
---
 pkgs/development/python-modules/pgsanity/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pgsanity/default.nix b/pkgs/development/python-modules/pgsanity/default.nix
index 7f1c482977a3..df957c92c686 100644
--- a/pkgs/development/python-modules/pgsanity/default.nix
+++ b/pkgs/development/python-modules/pgsanity/default.nix
@@ -20,6 +20,9 @@ buildPythonPackage rec {
     unittestCheckHook
     postgresql
   ];
+
+  unittestFlagsArray = [ "test" ];
+
   propagatedBuildInputs = [ postgresql ];
 
   meta = with lib; {
