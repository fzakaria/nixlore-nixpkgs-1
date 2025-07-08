From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dj-database-url: 3.0.0 -> 3.0.1
Date: Tue, 08 Jul 2025 22:55:01 +0000
Message-ID: <423650.patch.6aa7c4e36ad4@nixpkgs.nixlore.dev>
In-Reply-To: <423650@nixpkgs.nixlore.dev>
References: <423650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423650/commits/6aa7c4e36ad48de91233dedf98eeda6b6ab0afea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/jazzband/dj-database-url/releases/tag/v3.0.1
---
 .../python-modules/dj-database-url/default.nix         | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/dj-database-url/default.nix b/pkgs/development/python-modules/dj-database-url/default.nix
index 54998d85bbb8..1a2a93544ef4 100644
--- a/pkgs/development/python-modules/dj-database-url/default.nix
+++ b/pkgs/development/python-modules/dj-database-url/default.nix
@@ -4,27 +4,23 @@
   fetchFromGitHub,
   django,
   setuptools,
-  typing-extensions,
 }:
 
 buildPythonPackage rec {
   pname = "dj-database-url";
-  version = "3.0.0";
+  version = "3.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jazzband";
     repo = "dj-database-url";
     tag = "v${version}";
-    hash = "sha256-olE1tufGXOl8rOKN+Pa0eXhYEzeQxTqj50X6AVwYkM8=";
+    hash = "sha256-wiPTszgix4QjF82f5mmNvDKGspYl15jScK2TAsP5zP8=";
   };
 
   build-system = [ setuptools ];
 
-  dependencies = [
-    django
-    typing-extensions
-  ];
+  dependencies = [ django ];
 
   # Tests access a DB via network
   doCheck = false;
