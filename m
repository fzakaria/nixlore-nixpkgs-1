From: "Casey Link" <unnamedrambler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] SQ ocis bin 71
Date: Tue, 20 May 2025 17:53:34 +0000
Message-ID: <409137.patch.33e966849427@nixpkgs.nixlore.dev>
In-Reply-To: <409137@nixpkgs.nixlore.dev>
References: <409137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409137/commits/33e9668494270c35e195208aa6d244245f7f819f
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/ocis_71-bin/package.nix | 2 +-
 pkgs/by-name/oc/ocis_71-bin/update.py   | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/oc/ocis_71-bin/package.nix b/pkgs/by-name/oc/ocis_71-bin/package.nix
index c6d0da834eac..b9cd86a41f1f 100644
--- a/pkgs/by-name/oc/ocis_71-bin/package.nix
+++ b/pkgs/by-name/oc/ocis_71-bin/package.nix
@@ -37,7 +37,7 @@ let
     ."hash_${arch}-${os}";
 in
 stdenv.mkDerivation (finalAttrs: {
-  pname = "ocis-bin";
+  pname = "ocis_71-bin";
   version = "7.1.0";
 
   src = fetchurl {
diff --git a/pkgs/by-name/oc/ocis_71-bin/update.py b/pkgs/by-name/oc/ocis_71-bin/update.py
index 3aad7c5b45b5..a37867befab7 100755
--- a/pkgs/by-name/oc/ocis_71-bin/update.py
+++ b/pkgs/by-name/oc/ocis_71-bin/update.py
@@ -1,7 +1,7 @@
 #!/usr/bin/env nix-shell
 #!nix-shell -I nixpkgs=./. -i python3 -p common-updater-scripts gnused nix coreutils python312
 """
-Updater script for the ocis-bin package.
+Updater script for the ocis_71-bin package.
 
 This script fetches an HTML table from a specified URL and parses it to determine the release type
 (either "Rolling" or "Production") of a given software version. It uses the built-in urllib.request
@@ -22,7 +22,7 @@ TRACKING_CHANNEL = "Production"  # Either Rolling or Production
 GITHUB_TOKEN = os.getenv("GITHUB_TOKEN", None)
 
 MAJOR_MINOR_VERSION = 7.1
-PKG_NAME = f"ocis-bin71"
+PKG_NAME = f"ocis_71-bin"
 
 class TableParser(HTMLParser):
     def __init__(self, version):
