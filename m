From: "detroyejr" <detroyejr@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plex-desktop: remove version from desktop exec
Date: Wed, 09 Oct 2024 00:40:19 +0000
Message-ID: <347376.patch.e62df321708a@nixpkgs.nixlore.dev>
In-Reply-To: <347376@nixpkgs.nixlore.dev>
References: <347376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347376/commits/e62df321708a25ce95e0a13750edf66489636665
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plex-desktop/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/pl/plex-desktop/package.nix b/pkgs/by-name/pl/plex-desktop/package.nix
index ba793768d634..aa79d6040db4 100644
--- a/pkgs/by-name/pl/plex-desktop/package.nix
+++ b/pkgs/by-name/pl/plex-desktop/package.nix
@@ -130,10 +130,7 @@ buildFHSEnv {
     substituteInPlace $out/share/applications/plex-desktop.desktop \
       --replace-fail \
       'Icon=''${SNAP}/meta/gui/icon.png' \
-      'Icon=${plex-desktop}/meta/gui/icon.png' \
-      --replace-fail \
-      'Exec=plex-desktop' \
-      'Exec=plex-desktop-${version}'
+      'Icon=${plex-desktop}/meta/gui/icon.png'
   '';
 
   runScript = writeShellScript "plex-desktop.sh" ''
