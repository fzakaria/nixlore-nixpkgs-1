From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xandikos: 0.2.11 -> 0.2.12
Date: Thu, 31 Oct 2024 13:43:33 +0000
Message-ID: <352604.patch.49891af6f61e@nixpkgs.nixlore.dev>
In-Reply-To: <352604@nixpkgs.nixlore.dev>
References: <352604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352604/commits/49891af6f61eb2a03a8302bfe451c23c51dcfd40
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/xandikos/default.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/servers/xandikos/default.nix b/pkgs/servers/xandikos/default.nix
index d86ff503e803..cfaeef7b1315 100644
--- a/pkgs/servers/xandikos/default.nix
+++ b/pkgs/servers/xandikos/default.nix
@@ -1,6 +1,5 @@
 {
   fetchFromGitHub,
-  fetchpatch2,
   lib,
   nixosTests,
   python3Packages,
@@ -8,7 +7,7 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "xandikos";
-  version = "0.2.11";
+  version = "0.2.12";
   pyproject = true;
 
   disabled = python3Packages.pythonOlder "3.9";
@@ -17,18 +16,9 @@ python3Packages.buildPythonApplication rec {
     owner = "jelmer";
     repo = "xandikos";
     rev = "refs/tags/v${version}";
-    hash = "sha256-cBsceJ6tib8OYx5L2Hv2AqRS+ADRSLIuJGIULNpAmEI=";
+    hash = "sha256-wdEwIVN9dkLVj8oe+2eh5n258pZRfKgLgzVCmwafCis=";
   };
 
-  patches = [
-    (fetchpatch2 {
-      name = "fix-compatibility-with-icalendar-v6.patch";
-      url = "https://github.com/jelmer/xandikos/commit/ae8924c374ed86b2efde5bfbc75e56f6d8318086.patch";
-      excludes = [ "requirements.txt" ];
-      hash = "sha256-PCKo5C6Ejw9ZsFFLAMw1ZtMoCq9gJxR65K7CM6RUYwU=";
-    })
-  ];
-
   build-system = with python3Packages; [
     setuptools
   ];
