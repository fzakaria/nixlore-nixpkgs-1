From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edac-utils: set meta.mainProgram
Date: Thu, 15 May 2025 12:44:53 +0000
Message-ID: <407344.patch.e67dc71048a8@nixpkgs.nixlore.dev>
In-Reply-To: <407344@nixpkgs.nixlore.dev>
References: <407344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407344/commits/e67dc71048a817db7917dba503facc52c1caf782
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is also `edac-ctl`, but this seems more likely what one wants
*most* of the time. Either way, better than no mainProgram.
---
 pkgs/by-name/ed/edac-utils/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ed/edac-utils/package.nix b/pkgs/by-name/ed/edac-utils/package.nix
index ce70e919732f..233871149f09 100644
--- a/pkgs/by-name/ed/edac-utils/package.nix
+++ b/pkgs/by-name/ed/edac-utils/package.nix
@@ -54,6 +54,7 @@ stdenv.mkDerivation {
   meta = with lib; {
     homepage = "https://github.com/grondo/edac-utils";
     description = "Handles the reporting of hardware-related memory errors";
+    mainProgram = "edac-util";
     license = licenses.gpl2Plus;
     platforms = platforms.linux;
   };
