From: "matt1432" <98562002+matt1432@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotifywm: make links to .desktop file and icons
Date: Mon, 16 Oct 2023 16:02:50 +0000
Message-ID: <261433.patch.b2e0ebbb77d1@nixpkgs.nixlore.dev>
In-Reply-To: <261433@nixpkgs.nixlore.dev>
References: <261433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261433/commits/b2e0ebbb77d1e58a80f901995af49a2b1d58ccd7
X-GitHub-Login: matt1432
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/spotifywm/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/spotifywm/default.nix b/pkgs/applications/audio/spotifywm/default.nix
index c2248056834e..00163aeae4c2 100644
--- a/pkgs/applications/audio/spotifywm/default.nix
+++ b/pkgs/applications/audio/spotifywm/default.nix
@@ -17,10 +17,14 @@ stdenv.mkDerivation {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/{bin,lib}
+    mkdir -p $out/{bin,lib,share}
     install -Dm644 spotifywm.so $out/lib/
     ln -sf ${spotify}/bin/spotify $out/bin/spotify
 
+    # add symlinks for desktop file and icons
+    ln -sf ${spotify}/share/applications/ $out/share/applications
+    ln -sf ${spotify}/share/icons $out/share/icons
+
     # wrap spotify to use spotifywm.so
     wrapProgram $out/bin/spotify --set LD_PRELOAD "$out/lib/spotifywm.so"
     # backwards compatibility for people who are using the "spotifywm" binary
