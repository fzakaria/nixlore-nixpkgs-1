From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.pip: add tomli for python < 3.11
Date: Sat, 04 May 2024 21:50:00 +0000
Message-ID: <309124.patch.e52a720986e0@nixpkgs.nixlore.dev>
In-Reply-To: <309124@nixpkgs.nixlore.dev>
References: <309124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309124/commits/e52a720986e0aa1f6127b210c5d1c69b748d0976
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pip/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pip/default.nix b/pkgs/development/python-modules/pip/default.nix
index 72b7eb88df72..e87dc8fdf80a 100644
--- a/pkgs/development/python-modules/pip/default.nix
+++ b/pkgs/development/python-modules/pip/default.nix
@@ -1,5 +1,6 @@
 { lib
 , buildPythonPackage
+, pythonOlder
 , fetchFromGitHub
 , installShellFiles
 , mock
@@ -12,6 +13,7 @@
 
 # docs
 , sphinx
+, tomli
 
 # coupled downsteam dependencies
 , pip-tools
@@ -42,7 +44,7 @@ buildPythonPackage rec {
 
     # docs
     sphinx
-  ];
+  ] ++ lib.optionals (pythonOlder "3.11") [ tomli ];
 
   outputs = [
     "out"
