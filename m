From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] python3Packages.magic: expose version and pname
Date: Mon, 02 Dec 2024 23:20:29 +0000
Message-ID: <361250.patch.83ae8e7fc75d@nixpkgs.nixlore.dev>
In-Reply-To: <361250@nixpkgs.nixlore.dev>
References: <361250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361250/commits/83ae8e7fc75d9ea6f99ff93d693071499e995695
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/magic/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/magic/default.nix b/pkgs/development/python-modules/magic/default.nix
index fac5e681fbb8..b37f0d604cf3 100644
--- a/pkgs/development/python-modules/magic/default.nix
+++ b/pkgs/development/python-modules/magic/default.nix
@@ -6,9 +6,7 @@
 }:
 
 buildPythonPackage {
-  name = pkgs.file.name;
-
-  src = pkgs.file.src;
+  inherit (pkgs.file) pname version src;
 
   patchPhase = ''
     substituteInPlace python/magic.py --replace "find_library('magic')" "'${pkgs.file}/lib/libmagic${stdenv.hostPlatform.extensions.sharedLibrary}'"
