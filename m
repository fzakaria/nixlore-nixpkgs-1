From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] rftg: remove
Date: Wed, 04 Dec 2024 09:16:38 +0000
Message-ID: <361708.patch.3a76a34b27a9@nixpkgs.nixlore.dev>
In-Reply-To: <361708@nixpkgs.nixlore.dev>
References: <361708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361708/commits/3a76a34b27a92774e31bd0aa1d3a15c38c5fc3ab
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rf/rftg/package.nix | 23 -----------------------
 pkgs/top-level/aliases.nix       |  1 +
 2 files changed, 1 insertion(+), 23 deletions(-)
 delete mode 100644 pkgs/by-name/rf/rftg/package.nix

diff --git a/pkgs/by-name/rf/rftg/package.nix b/pkgs/by-name/rf/rftg/package.nix
deleted file mode 100644
index 8e30b7ff9a2e..000000000000
--- a/pkgs/by-name/rf/rftg/package.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{ lib, stdenv, fetchurl, gtk2, pkg-config }:
-
-stdenv.mkDerivation rec {
-
-  pname = "rftg";
-  version = "0.9.4";
-
-  src = fetchurl {
-    url = "http://keldon.net/rftg/rftg-${version}.tar.bz2";
-    sha256 = "0j2y6ggpwdlvyqhirp010aix2g6aacj3kvggvpwzxhig30x9vgq8";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ gtk2.dev ];
-
-  meta = {
-    homepage = "http://keldon.net/rftg/";
-    description = "Implementation of the card game Race for the Galaxy, including an AI";
-    license = lib.licenses.gpl2Plus;
-    maintainers = [ ];
-  };
-
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 17eec2342880..bdc028c56c08 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1101,6 +1101,7 @@ mapAliases {
   retroarchBare = retroarch-bare; # Added 2024-11-23
   retroarchFull = retroarch-full; # Added 2024-11-23
   retroshare06 = retroshare;
+  rftg = throw "'rftg' has been removed due to lack of maintenance upstream."; # Added 2024-12-04
   rigsofrods = rigsofrods-bin; # Added 2023-03-22
   ring-daemon = throw "'ring-daemon' has been renamed to/replaced by 'jami-daemon'"; # Converted to throw 2024-10-17
   rippled = throw "rippled has been removed as it was broken and had not been updated since 2022"; # Added 2024-11-25
