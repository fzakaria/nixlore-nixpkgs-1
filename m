From: "goyalyashpal" <yashpalgoyal1304@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/30] enh: Add --dir option explicitly
Date: Mon, 30 Jun 2025 15:14:41 +0000
Message-ID: <421273.patch.aa1031b7958d@nixpkgs.nixlore.dev>
In-Reply-To: <421273@nixpkgs.nixlore.dev>
References: <421273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421273/commits/aa1031b7958dd0080aa79f0c9849924412ec5609
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/theia-ide/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/th/theia-ide/package.nix b/pkgs/by-name/th/theia-ide/package.nix
index a6d758a9065d..609c7858736b 100644
--- a/pkgs/by-name/th/theia-ide/package.nix
+++ b/pkgs/by-name/th/theia-ide/package.nix
@@ -156,6 +156,7 @@ stdenv.mkDerivation rec {
 
     # Specify Dist etc. as fix for:  ENOENT: ... electron (bin*)
     yarn --offline electron package:preview \
+      --dir \
       -c.electronDist=${electron.dist} \
       -c.electronVersion=${electron.version} \
       ;
