From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] tigervnc: broken on darwin
Date: Tue, 20 May 2025 11:12:08 +0000
Message-ID: <409035.patch.43aa4e698256@nixpkgs.nixlore.dev>
In-Reply-To: <409035@nixpkgs.nixlore.dev>
References: <409035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409035/commits/43aa4e69825672c87456788d5a5bd8119cf06f37
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See also https://github.com/TigerVNC/tigervnc/issues/877 .

From reading

https://github.com/TigerVNC/tigervnc/issues/877

tigervnc is supposed to build on Darwin platform,
so we set the `broken` flag to indicate something's wrong here.
---
 pkgs/by-name/ti/tigervnc/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ti/tigervnc/package.nix b/pkgs/by-name/ti/tigervnc/package.nix
index 92853c15b8ed..c4f967f87a43 100644
--- a/pkgs/by-name/ti/tigervnc/package.nix
+++ b/pkgs/by-name/ti/tigervnc/package.nix
@@ -194,6 +194,7 @@ stdenv.mkDerivation rec {
     description = "Fork of tightVNC, made in cooperation with VirtualGL";
     maintainers = [ ];
     platforms = lib.platforms.unix;
+    broken = stdenv.hostPlatform.isDarwin;
     # Prevent a store collision.
     priority = 4;
   };
