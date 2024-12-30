From: "Brian Brunner" <brian.brunner.bb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] poptracker: add update script
Date: Mon, 30 Dec 2024 18:24:00 +0000
Message-ID: <369461.patch.6a811e2e8d0a@nixpkgs.nixlore.dev>
In-Reply-To: <369461@nixpkgs.nixlore.dev>
References: <369461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369461/commits/6a811e2e8d0a8b3e40106b34747b9068ced0a6d4
X-GitHub-Login: Briaoeuidhtns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/poptracker/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/po/poptracker/package.nix b/pkgs/by-name/po/poptracker/package.nix
index 8020e5da4f60..3c5bef6af15c 100644
--- a/pkgs/by-name/po/poptracker/package.nix
+++ b/pkgs/by-name/po/poptracker/package.nix
@@ -12,6 +12,7 @@
   makeWrapper,
   makeDesktopItem,
   copyDesktopItems,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -26,6 +27,8 @@ stdenv.mkDerivation (finalAttrs: {
     fetchSubmodules = true;
   };
 
+  passthru.updateScript = nix-update-script { };
+
   patches = [ ./assets-path.diff ];
 
   postPatch = ''
