From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib2geom: fix cross compilation
Date: Fri, 20 Dec 2024 01:44:38 +0000
Message-ID: <366690.patch.1973e2a627a7@nixpkgs.nixlore.dev>
In-Reply-To: <366690@nixpkgs.nixlore.dev>
References: <366690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366690/commits/1973e2a627a7614395a336f113cb2a23be7add44
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gtest is required unconditionally since we are always building the test binaries
---
 pkgs/by-name/li/lib2geom/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/li/lib2geom/package.nix b/pkgs/by-name/li/lib2geom/package.nix
index 13e9219537fa..8e86b6e87f2a 100644
--- a/pkgs/by-name/li/lib2geom/package.nix
+++ b/pkgs/by-name/li/lib2geom/package.nix
@@ -41,9 +41,6 @@ stdenv.mkDerivation rec {
     gsl
     cairo
     double-conversion
-  ];
-
-  nativeCheckInputs = [
     gtest
   ];
 
