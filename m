From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] Use normal stdenv
Date: Thu, 14 Dec 2023 22:12:07 +0000
Message-ID: <274313.patch.740584136c38@nixpkgs.nixlore.dev>
In-Reply-To: <274313@nixpkgs.nixlore.dev>
References: <274313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274313/commits/740584136c387a826c17eb5fe77d3a1ac0080131
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simulide/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/simulide/package.nix b/pkgs/by-name/si/simulide/package.nix
index 2102cdc0f55f..323684212a5f 100644
--- a/pkgs/by-name/si/simulide/package.nix
+++ b/pkgs/by-name/si/simulide/package.nix
@@ -1,4 +1,5 @@
 { lib
+, stdenv
 , gccStdenv # Darwin also needs gcc
 , fetchbzr
 , substituteAll
@@ -26,7 +27,7 @@ let
   versionInfo = if old then versionTable.old else versionTable.new;
 in
 
-gccStdenv.mkDerivation {
+stdenv.mkDerivation {
   pname = "simulide";
   version = "${versionInfo.version}-${versionInfo.release}";
 
