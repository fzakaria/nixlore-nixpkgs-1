From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] c3c: specify meta.mainProgram
Date: Tue, 16 Apr 2024 02:37:51 +0000
Message-ID: <304409.patch.598462adbd53@nixpkgs.nixlore.dev>
In-Reply-To: <304409@nixpkgs.nixlore.dev>
References: <304409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304409/commits/598462adbd5322dee73893cb135ce2389f293665
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

causes a warning when we try to use lib.getExe in later commits
---
 pkgs/development/compilers/c3c/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/c3c/default.nix b/pkgs/development/compilers/c3c/default.nix
index 4310ad931792..d394ecbc4c21 100644
--- a/pkgs/development/compilers/c3c/default.nix
+++ b/pkgs/development/compilers/c3c/default.nix
@@ -56,5 +56,6 @@ llvmPackages.stdenv.mkDerivation rec {
     license = licenses.lgpl3Only;
     maintainers = with maintainers; [ luc65r ];
     platforms = platforms.all;
+    mainProgram = "c3c";
   };
 }
