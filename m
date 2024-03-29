From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hetznerHEAD: init at 0.9pre20221026.
Date: Fri, 29 Mar 2024 15:32:01 +0000
Message-ID: <300023.patch.605bd14107cd@nixpkgs.nixlore.dev>
In-Reply-To: <300023@nixpkgs.nixlore.dev>
References: <300023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300023/commits/605bd14107cdcdda2295ec50f861fd3d808a80b0
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.8.3 is out of date, in particular it does not support rescue mode
with SSH keys specified.
---
 .../python-modules/hetzner/default.nix        | 20 +++++++++++++------
 pkgs/top-level/python-packages.nix            |  4 ++++
 2 files changed, 18 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/hetzner/default.nix b/pkgs/development/python-modules/hetzner/default.nix
index 07b8f0ed2d42..65da765d6e32 100644
--- a/pkgs/development/python-modules/hetzner/default.nix
+++ b/pkgs/development/python-modules/hetzner/default.nix
@@ -1,18 +1,26 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-}:
-
-buildPythonPackage rec {
+, head ? false
+}: let
+  version-info = if head then {
+    version = "0.9pre20221026";
+    rev = "e9f802c7b37a23efa3e6411364a5333c9c956258";
+    sha256 = "sha256-s0d0rTK5sZVE6H/cESvc/IXenDdM2oZvdlx6k5fA5W8=";
+  } else rec {
+    version = "0.8.3";
+    rev = "v${version}";
+    sha256 = "0nhm7j2y4rgmrl0c1rklg982qllp7fky34dchqwd4czbsdnv9j7a";
+  };
+in buildPythonPackage {
   pname = "hetzner";
-  version = "0.8.3";
+  inherit (version-info) version;
   format = "setuptools";
 
   src = fetchFromGitHub {
+    inherit (version-info) rev sha256;
     repo = "hetzner";
     owner = "aszlig";
-    rev = "v${version}";
-    sha256 = "0nhm7j2y4rgmrl0c1rklg982qllp7fky34dchqwd4czbsdnv9j7a";
   };
 
   meta = with lib; {
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 61ed5392c5b2..0a83e9856dcd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5267,6 +5267,10 @@ self: super: with self; {
 
   hetzner = callPackage ../development/python-modules/hetzner { };
 
+  hetznerHEAD = callPackage ../development/python-modules/hetzner {
+    head = true;
+  };
+
   heudiconv = callPackage ../development/python-modules/heudiconv { };
 
   hexbytes = callPackage ../development/python-modules/hexbytes { };
