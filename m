From: "detroyejr" <detroyejr@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] plex-desktop: inherit pname, meta, and enable update.sh
Date: Tue, 01 Oct 2024 18:54:53 +0000
Message-ID: <345754.patch.4e3b69e11085@nixpkgs.nixlore.dev>
In-Reply-To: <345754@nixpkgs.nixlore.dev>
References: <345754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345754/commits/4e3b69e11085749f7e971a564043d219a0eb8ac1
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replaces #328708 and closes https://github.com/NixOS/nixpkgs/issues/345618
---
 pkgs/by-name/pl/plex-desktop/package.nix | 3 ++-
 pkgs/by-name/pl/plex-desktop/update.sh   | 1 +
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pl/plex-desktop/package.nix b/pkgs/by-name/pl/plex-desktop/package.nix
index fe5949f22cb1..ba793768d634 100644
--- a/pkgs/by-name/pl/plex-desktop/package.nix
+++ b/pkgs/by-name/pl/plex-desktop/package.nix
@@ -121,7 +121,7 @@ let
   };
 in
 buildFHSEnv {
-  name = "${pname}-${version}";
+  inherit pname version meta;
   targetPkgs = pkgs: [ xkeyboard_config ];
 
   extraInstallCommands = ''
@@ -152,4 +152,5 @@ buildFHSEnv {
     ${lib.toShellVars extraEnv}
     exec ${plex-desktop}/Plex.sh
   '';
+  passthru.updateScript = ./update.sh;
 }
diff --git a/pkgs/by-name/pl/plex-desktop/update.sh b/pkgs/by-name/pl/plex-desktop/update.sh
index 0cc509fb2b72..df51f79be0d9 100755
--- a/pkgs/by-name/pl/plex-desktop/update.sh
+++ b/pkgs/by-name/pl/plex-desktop/update.sh
@@ -73,6 +73,7 @@ sed --regexp-extended \
 # try to build the updated version
 #
 
+export NIXPKGS_ALLOW_UNFREE=1
 if ! nix-build -A plex-desktop "$nixpkgs"; then
   echo "The updated plex-desktop failed to build."
   exit 1
