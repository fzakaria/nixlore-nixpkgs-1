From: "apokryff" <megagugl530@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] xxh 0.8.12 0.8.14
Date: Wed, 25 Jun 2025 16:26:41 +0000
Message-ID: <419953.patch.17d865b16366@nixpkgs.nixlore.dev>
In-Reply-To: <419953@nixpkgs.nixlore.dev>
References: <419953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419953/commits/17d865b1636662cb935a65909aafb8e6bdf9262f
X-GitHub-Login: tuxperger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xx/xxh/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/xx/xxh/package.nix b/pkgs/by-name/xx/xxh/package.nix
index aefc852f97f4..1892af6abf80 100644
--- a/pkgs/by-name/xx/xxh/package.nix
+++ b/pkgs/by-name/xx/xxh/package.nix
@@ -5,22 +5,24 @@
   openssh,
   nixosTests,
 }:
-
 python3.pkgs.buildPythonApplication rec {
   pname = "xxh";
-  version = "0.8.12";
-  format = "setuptools";
-
+  version = "0.8.14";
+  pyproject = true;
   disabled = python3.pkgs.pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     tag = version;
-    hash = "sha256-3/AU2o72X7FE11NSXC6m9fFhmjzEDZ+OpTXg8yvv62A=";
+    hash = "sha256-Y1yTn0lZemQgWsW9wlW+aNndyTXGo46PCbCl0TGYspQ=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [
+    python3.pkgs.setuptools
+  ];
+
+  dependencies = [
     python3.pkgs.pexpect
     python3.pkgs.pyyaml
     openssh
