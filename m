From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.aiodocker: fix build
Date: Mon, 03 Mar 2025 01:43:32 +0000
Message-ID: <386548.patch.ce79cddc6146@nixpkgs.nixlore.dev>
In-Reply-To: <386548@nixpkgs.nixlore.dev>
References: <386548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386548/commits/ce79cddc61465556f2f1993c8d44d79198596227
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes https://hydra.nixos.org/build/290688716
---
 pkgs/development/python-modules/aiodocker/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/aiodocker/default.nix b/pkgs/development/python-modules/aiodocker/default.nix
index 13f5134d3cec..43e0e409a015 100644
--- a/pkgs/development/python-modules/aiodocker/default.nix
+++ b/pkgs/development/python-modules/aiodocker/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   aiohttp,
+  typing-extensions,
 }:
 
 buildPythonPackage rec {
@@ -18,7 +19,10 @@ buildPythonPackage rec {
     sha256 = "RL5Ck4wsBZO88afmoojeFKbdIeCjDo/SwNqUcERH6Ls=";
   };
 
-  propagatedBuildInputs = [ aiohttp ];
+  propagatedBuildInputs = [
+    aiohttp
+    typing-extensions
+  ];
 
   # tests require docker daemon
   doCheck = false;
