From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] halloy: add updateScript
Date: Tue, 25 Mar 2025 17:45:22 +0000
Message-ID: <393148.patch.512af6d2dd7b@nixpkgs.nixlore.dev>
In-Reply-To: <393148@nixpkgs.nixlore.dev>
References: <393148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393148/commits/512af6d2dd7b865de92aff7fee1c443e7c718921
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/halloy/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ha/halloy/package.nix b/pkgs/by-name/ha/halloy/package.nix
index d7828f242201..ebab765aeb55 100644
--- a/pkgs/by-name/ha/halloy/package.nix
+++ b/pkgs/by-name/ha/halloy/package.nix
@@ -6,6 +6,7 @@
   makeDesktopItem,
   libxkbcommon,
   makeWrapper,
+  nix-update-script,
   openssl,
   pkg-config,
   rustPlatform,
@@ -106,6 +107,8 @@ rustPlatform.buildRustPackage rec {
       makeWrapper "$out/bin/halloy" "$APP_DIR/MacOS/halloy"
     '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "IRC application";
     homepage = "https://github.com/squidowl/halloy";
