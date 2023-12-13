From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] Revert Merge #269680: buildMozillaMach: fix crashes due to libstdc++
Date: Wed, 13 Dec 2023 09:04:32 +0000
Message-ID: <273936.patch.0bdb0865fa33@nixpkgs.nixlore.dev>
In-Reply-To: <273936@nixpkgs.nixlore.dev>
References: <273936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273936/commits/0bdb0865fa33906cd6d0c28c35f4b8edfc8f6ae4
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 1216a5ba22a93a4a3a3bfdb4bff0f4727c576fcc, reversing
changes made to 3b8ca944ce5c089daf2bd739d0ae8e0849e88197.

The issue should've been fixed by cefdf8fb8673f3512ad085c3d926d362df3800cb.
---
 pkgs/applications/networking/browsers/firefox/common.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index 815fe5383ade..aadbb32d6e02 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -516,11 +516,6 @@ buildStdenv.mkDerivation ({
     LDFLAGS = "-Wl,-rpath,${placeholder "out"}/lib/${binaryName}";
   };
 
-  # workaround for clang statically linking against libstdc++
-  NIX_LDFLAGS = lib.optionals stdenv.cc.isGNU [
-    "-L${stdenv.cc.cc.lib}/lib"
-  ];
-
   # tests were disabled in configureFlags
   doCheck = false;
 
