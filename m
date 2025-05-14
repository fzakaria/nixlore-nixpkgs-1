From: "Kristian Krsnik" <git@krsnik.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] python3Packages.skidl: added missing dependency
Date: Wed, 14 May 2025 10:23:18 +0000
Message-ID: <406990.patch.f4c05abcf9b0@nixpkgs.nixlore.dev>
In-Reply-To: <406990@nixpkgs.nixlore.dev>
References: <406990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406990/commits/f4c05abcf9b02f96ad2b6bd964dba299fa58a5be
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additionally, updated the metadata.
---
 pkgs/development/python-modules/skidl/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/skidl/default.nix b/pkgs/development/python-modules/skidl/default.nix
index f7d4a032550b..a13f71228795 100644
--- a/pkgs/development/python-modules/skidl/default.nix
+++ b/pkgs/development/python-modules/skidl/default.nix
@@ -6,15 +6,15 @@
   kinparse,
   pyspice,
   graphviz,
+  sexpdata,
 }:
-
 buildPythonPackage rec {
   pname = "skidl";
   version = "2.0.1";
   format = "setuptools";
 
   src = fetchFromGitHub {
-    owner = "xesscorp";
+    owner = "devbisme";
     repo = "skidl";
     tag = version;
     sha256 = "sha256-EzKtXdQFB6kjaIuCYAsyFPlwmkefb5RJcnpFYCVHHb8=";
@@ -25,6 +25,7 @@ buildPythonPackage rec {
     kinparse
     pyspice
     graphviz
+    sexpdata
   ];
 
   # Checks require availability of the kicad symbol libraries.
@@ -32,9 +33,9 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "skidl" ];
 
   meta = with lib; {
-    description = "Module that extends Python with the ability to design electronic circuits";
+    description = "SKiDL is a module that extends Python with the ability to design electronic circuits";
     mainProgram = "netlist_to_skidl";
-    homepage = "https://xess.com/skidl/docs/_site/";
+    homepage = "https://devbisme.github.io/skidl/";
     license = licenses.mit;
     maintainers = with maintainers; [ matthuszagh ];
   };
