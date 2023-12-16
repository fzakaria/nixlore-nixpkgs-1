From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] opsdroid: support static dependencies environments
Date: Sat, 16 Dec 2023 23:55:30 +0000
Message-ID: <274848.patch.b16bbf713b62@nixpkgs.nixlore.dev>
In-Reply-To: <274848@nixpkgs.nixlore.dev>
References: <274848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274848/commits/b16bbf713b623338fd91fa1aca0456e230df6884
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`opsdroid` has a concept of skills and they are Python scripts
which can have dependencies, usually, `opsdroid` will do it for you
by `pip install` the environment.

On NixOS, this is very much undesired sometimes.
---
 pkgs/applications/networking/opsdroid/default.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/opsdroid/default.nix b/pkgs/applications/networking/opsdroid/default.nix
index d932e4faf411..617a02a7ad77 100644
--- a/pkgs/applications/networking/opsdroid/default.nix
+++ b/pkgs/applications/networking/opsdroid/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchFromGitHub, python3Packages }:
+{ lib, fetchpatch, fetchFromGitHub, python3Packages }:
 
 python3Packages.buildPythonPackage rec {
   pname = "opsdroid";
@@ -11,6 +11,16 @@ python3Packages.buildPythonPackage rec {
     hash = "sha256-PG//UOSPNTAW6Xs8rSWWmnoBAODHmh6Js/iOes/XSAs=";
   };
 
+  patches = [
+    # https://github.com/opsdroid/opsdroid/pull/2018
+    # This patch makes opsdroid much more usable on NixOS.
+    (fetchpatch {
+      name = "support-static-dependency-environment.patch";
+      url = "https://github.com/opsdroid/opsdroid/pull/2018/commits/802e7f3500b935bae21ee915c17efa6f512ad4f0.patch";
+      hash = "sha256-ahE0FVgwxIM3HmF2WFChmBeyuPbhUyYyD/YPfcMmu9k=";
+    })
+  ];
+
   disabled = !python3Packages.isPy3k;
 
   # tests folder is not included in release
