From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] fluffychat: remove useless zenity
Date: Sun, 08 Dec 2024 23:48:03 +0000
Message-ID: <363407.patch.2a6c78be41de@nixpkgs.nixlore.dev>
In-Reply-To: <363407@nixpkgs.nixlore.dev>
References: <363407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363407/commits/2a6c78be41deb29752afee7cc1b508eb61b0595f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fluffychat/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/fl/fluffychat/package.nix b/pkgs/by-name/fl/fluffychat/package.nix
index f3e0e4a0cfdc..482b8ddb5b0f 100644
--- a/pkgs/by-name/fl/fluffychat/package.nix
+++ b/pkgs/by-name/fl/fluffychat/package.nix
@@ -8,7 +8,6 @@
   flutter324,
   pulseaudio,
   makeDesktopItem,
-  zenity,
   olm,
 
   targetFlutterPlatform ? "linux",
@@ -64,8 +63,6 @@ flutter324.buildFlutterApplication (
 
     runtimeDependencies = [ pulseaudio ];
 
-    extraWrapProgramArgs = "--prefix PATH : ${zenity}/bin";
-
     env.NIX_LDFLAGS = "-rpath-link ${libwebrtcRpath}";
 
     desktopItem = makeDesktopItem {
