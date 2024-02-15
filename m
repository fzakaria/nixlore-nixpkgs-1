From: "rucadi" <ruben.cano96@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Remove the bin first
Date: Thu, 15 Feb 2024 18:10:32 +0000
Message-ID: <289110.patch.c891f404ef4b@nixpkgs.nixlore.dev>
In-Reply-To: <289110@nixpkgs.nixlore.dev>
References: <289110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289110/commits/c891f404ef4b2da88bc3000d05d68fcf305af446
X-GitHub-Login: Rucadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/fehviewer/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/fehviewer/default.nix b/pkgs/applications/misc/fehviewer/default.nix
index d857a93267bf..3216f91bf2c5 100644
--- a/pkgs/applications/misc/fehviewer/default.nix
+++ b/pkgs/applications/misc/fehviewer/default.nix
@@ -25,6 +25,7 @@ flutter.buildFlutterApplication rec {
   '';
 
   postInstall = ''
+    rm -rf $out/bin/*
     makeWrapper $out/app/fehviewer $out/bin/fehviewer  \
             --prefix LD_LIBRARY_PATH : $out/app/lib
   '';
