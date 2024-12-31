From: "melvyn" <melvyn2@dnsense.pub>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] seahub: 11.0.12 -> 12.0.11
Date: Tue, 31 Dec 2024 01:55:30 +0000
Message-ID: <369550.patch.89e01dba3e6c@nixpkgs.nixlore.dev>
In-Reply-To: <369550@nixpkgs.nixlore.dev>
References: <369550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369550/commits/89e01dba3e6c74ab87caf4173ab25744e917ee91
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seahub/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/se/seahub/package.nix b/pkgs/by-name/se/seahub/package.nix
index b1df123cd814..e529a4f8b149 100644
--- a/pkgs/by-name/se/seahub/package.nix
+++ b/pkgs/by-name/se/seahub/package.nix
@@ -8,14 +8,14 @@
 }:
 python3.pkgs.buildPythonApplication rec {
   pname = "seahub";
-  version = "11.0.12";
+  version = "12.0.11";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "haiwen";
     repo = "seahub";
-    rev = "d998361dd890cac3f6d6ebec3af47a589e0332bc"; # using a fixed revision because upstream may re-tag releases :/
-    hash = "sha256-n56sRZ9TVb37JA0+12ZoF2Mt7dADjaYk7V0PmdBY0EU=";
+    rev = "cd9cedbeb337a7503098bf627214e88a84d0c63e"; # using a fixed revision because upstream may re-tag releases :/
+    hash = "sha256-mXaehtgj9vwTjvR3zUR0ButCtFuZAojXYRq9HEJIMfo=";
   };
 
   dontBuild = true;
@@ -44,7 +44,7 @@ python3.pkgs.buildPythonApplication rec {
     chardet
     pyjwt
     pycryptodome
-    pyopenssl
+    # The correct version of pyopenssl is transitively provided by djangosaml2 -> pysaml2 -> pyopenssl
     python-ldap
     qrcode
     pysearpc
