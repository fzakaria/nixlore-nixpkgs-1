From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Revert "python3Packages.xapp: 2.4.1 -> 21"
Date: Wed, 05 Jun 2024 13:47:17 +0000
Message-ID: <317460.patch.33c2a871a243@nixpkgs.nixlore.dev>
In-Reply-To: <317460@nixpkgs.nixlore.dev>
References: <317460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317460/commits/33c2a871a243670387f5c22618abe789f6b7a9c6
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 458c58145981871a02e03692e1663441acbfae9e.

The master.* tags are not stable tags and can be re-tagged.
---
 pkgs/development/python-modules/xapp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/xapp/default.nix b/pkgs/development/python-modules/xapp/default.nix
index 4f45ab5a5408..9d1e8b124b6d 100644
--- a/pkgs/development/python-modules/xapp/default.nix
+++ b/pkgs/development/python-modules/xapp/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "xapp";
-  version = "21";
+  version = "2.4.1";
 
   format = "other";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "python-xapp";
-    rev = "refs/tags/master.mint${version}";
+    rev = version;
     hash = "sha256-Kvhp+biZ+KK9FYma/8cUEaQCHPKMLjOO909kbyMLQ3o=";
   };
 
