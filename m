From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] Revert "python313Packages.bundlewrap: drop passlib constraint"
Date: Thu, 03 Apr 2025 21:34:42 +0000
Message-ID: <395862.patch.ff5687c783bd@nixpkgs.nixlore.dev>
In-Reply-To: <395862@nixpkgs.nixlore.dev>
References: <395862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395862/commits/ff5687c783bd98543c581314228e477e1b7bd1fe
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit a97b72577880b9658ed83dc5da5595582a9ed7a7.
---
 pkgs/development/python-modules/bundlewrap/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/python-modules/bundlewrap/default.nix b/pkgs/development/python-modules/bundlewrap/default.nix
index 05efac3ed97c..98d07040218b 100644
--- a/pkgs/development/python-modules/bundlewrap/default.nix
+++ b/pkgs/development/python-modules/bundlewrap/default.nix
@@ -31,12 +31,6 @@ buildPythonPackage rec {
   };
 
   build-system = [ setuptools ];
-
-  pythonRemoveDeps = [
-    # distinfo renamed to libpass, but still imports as passlib
-    "passlib"
-  ];
-
   dependencies = [
     setuptools
     cryptography
