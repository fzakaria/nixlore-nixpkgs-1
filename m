From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] tkimg: mark as broken on aarch64-darwin
Date: Mon, 24 Mar 2025 10:35:05 +0000
Message-ID: <392675.patch.53e7ab6510ae@nixpkgs.nixlore.dev>
In-Reply-To: <392675@nixpkgs.nixlore.dev>
References: <392675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392675/commits/53e7ab6510ae8dc24d160476df6e0e34dd7d09b3
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tcl-modules/by-name/tk/tkimg/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tcl-modules/by-name/tk/tkimg/package.nix b/pkgs/development/tcl-modules/by-name/tk/tkimg/package.nix
index ad737f13a355..d727ced33b05 100644
--- a/pkgs/development/tcl-modules/by-name/tk/tkimg/package.nix
+++ b/pkgs/development/tcl-modules/by-name/tk/tkimg/package.nix
@@ -41,6 +41,8 @@ tcl.mkTclDerivation rec {
     homepage = "https://sourceforge.net/projects/tkimg/";
     description = "Img package adds several image formats to Tcl/Tk";
     maintainers = with lib.maintainers; [ matthewcroughan ];
+    # fdopen is not defined but used.
+    badPlatforms = [ "aarch64-darwin" ];
     license = lib.licenses.bsd3;
     platforms = lib.platforms.unix;
   };
