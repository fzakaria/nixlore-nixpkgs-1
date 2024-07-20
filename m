From: "detroyejr" <detroyejr@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] plex-desktop: inherit meta and enable automatic updates
Date: Sat, 20 Jul 2024 17:37:42 +0000
Message-ID: <328708.patch.88ef44241b6c@nixpkgs.nixlore.dev>
In-Reply-To: <328708@nixpkgs.nixlore.dev>
References: <328708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328708/commits/88ef44241b6cd47279ce34c90db39253d4606a1a
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plex-desktop/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pl/plex-desktop/package.nix b/pkgs/by-name/pl/plex-desktop/package.nix
index d982a84f1d67..e9b3a2077fcd 100644
--- a/pkgs/by-name/pl/plex-desktop/package.nix
+++ b/pkgs/by-name/pl/plex-desktop/package.nix
@@ -121,6 +121,7 @@ let
   };
 in
 buildFHSEnv {
+  inherit meta;
   name = "${pname}-${version}";
   targetPkgs = pkgs: [ xkeyboard_config ];
 
@@ -148,4 +149,5 @@ buildFHSEnv {
     ${lib.toShellVars extraEnv}
     exec ${plex-desktop}/Plex.sh
   '';
+  passthru.updateScript = ./update.sh;
 }
