From: "Ophestra Umiker" <contrib@ophivana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dev86: unstable-2022-07-19 -> unstable-2024-03-28
Date: Tue, 03 Dec 2024 12:50:06 +0000
Message-ID: <361439.patch.6242332e2646@nixpkgs.nixlore.dev>
In-Reply-To: <361439@nixpkgs.nixlore.dev>
References: <361439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361439/commits/6242332e26462786f121c34e23522ebf577ea69c
X-GitHub-Login: ophestra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build failure.
---
 pkgs/by-name/de/dev86/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/de/dev86/package.nix b/pkgs/by-name/de/dev86/package.nix
index e3da58d11f74..887aba27e1b8 100644
--- a/pkgs/by-name/de/dev86/package.nix
+++ b/pkgs/by-name/de/dev86/package.nix
@@ -1,17 +1,18 @@
 { lib
 , stdenv
-, fetchFromGitHub
+, fetchFromGitea
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dev86";
-  version = "unstable-2022-07-19";
+  version = "0-unstable-2024-03-28";
 
-  src = fetchFromGitHub {
+  src = fetchFromGitea {
+    domain = "codeberg.org";
     owner = "jbruchon";
     repo = "dev86";
-    rev = "f5cd3e5c17a0d3cd8298bac8e30bed6e59c4e57a";
-    hash = "sha256-CWeboFkJkpKHZ/wkuvMj5a+5qB2uzAtoYy8OdyYErMg=";
+    rev = "a6a438062e8e36a7407d44c41a3958a4451e598d";
+    hash = "sha256-8aris/WLHMEOs2Eg8XfEUTaYIpmUk1NTEaRxm7xLreU=";
   };
 
   makeFlags = [ "PREFIX=${placeholder "out"}" ];
