From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "electron-bin: remove leftover logic"
Date: Mon, 03 Mar 2025 10:32:48 +0000
Message-ID: <386669.patch.d9f297e2058d@nixpkgs.nixlore.dev>
In-Reply-To: <386669@nixpkgs.nixlore.dev>
References: <386669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386669/commits/d9f297e2058d2a27206f4b8ea9cb838aaff348ad
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 64f90c5682eeab4c9ec8aa97c34fe83654600c96.
---
 pkgs/development/tools/electron/binary/generic.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/electron/binary/generic.nix b/pkgs/development/tools/electron/binary/generic.nix
index df92207ec0b2..42bb8ed3799f 100644
--- a/pkgs/development/tools/electron/binary/generic.nix
+++ b/pkgs/development/tools/electron/binary/generic.nix
@@ -151,8 +151,9 @@ let
     dontBuild = true;
 
     installPhase = ''
-      mkdir -p $out/libexec/electron
+      mkdir -p $out/libexec/electron $out/bin
       unzip -d $out/libexec/electron $src
+      ln -s $out/libexec/electron/electron $out/bin
       chmod u-x $out/libexec/electron/*.so*
     '';
 
