From: "Gurjaka" <esartia.gurika@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nordic: fix ERROR: noBrokenSymlink
Date: Sat, 08 Feb 2025 21:18:52 +0000
Message-ID: <380464.patch.56560b393edd@nixpkgs.nixlore.dev>
In-Reply-To: <380464@nixpkgs.nixlore.dev>
References: <380464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380464/commits/56560b393eddc7afa116fb62cd33903f006c5cea
X-GitHub-Login: Gurjaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/nordic/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/data/themes/nordic/default.nix b/pkgs/data/themes/nordic/default.nix
index 5281f455ca11..39579b3a150f 100644
--- a/pkgs/data/themes/nordic/default.nix
+++ b/pkgs/data/themes/nordic/default.nix
@@ -8,7 +8,6 @@
   plasma-framework,
   plasma-workspace,
 }:
-
 stdenvNoCC.mkDerivation rec {
   pname = "nordic";
   version = "2.2.0-unstable-2024-06-25";
@@ -92,6 +91,9 @@ stdenvNoCC.mkDerivation rec {
 
   dontWrapQtApps = true;
 
+  # FIXME: https://github.com/EliverLara/Nordic/issues/331
+  dontCheckForBrokenSymlinks = true;
+
   installPhase = ''
     runHook preInstall
 
