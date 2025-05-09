From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/18] dia: use C++20
Date: Fri, 09 May 2025 16:40:50 +0000
Message-ID: <405646.patch.c1848e8bbbe5@nixpkgs.nixlore.dev>
In-Reply-To: <405646@nixpkgs.nixlore.dev>
References: <405646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405646/commits/c1848e8bbbe589674a3613c482e1761a49b47661
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build with latest Poppler
---
 pkgs/by-name/di/dia/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/dia/package.nix b/pkgs/by-name/di/dia/package.nix
index fbb11047880d..fb9b8df29c84 100644
--- a/pkgs/by-name/di/dia/package.nix
+++ b/pkgs/by-name/di/dia/package.nix
@@ -33,8 +33,8 @@ stdenv.mkDerivation {
     hash = "sha256-U+8TUE1ULt6MNxnvw9kFjCAVBecUy2Sarof6H9+kR7Q=";
   };
 
-  # Required for the PDF plugin when building with clang.
-  CXXFLAGS = "-std=c++17";
+  # Required for the PDF plugin
+  CXXFLAGS = "-std=c++20";
 
   preConfigure = ''
     patchShebangs .
