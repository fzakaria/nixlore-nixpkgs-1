From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] slack: remove redundant conditional, replace -> replace-fail
Date: Wed, 07 May 2025 12:36:41 +0000
Message-ID: <404906.patch.db37fa47c448@nixpkgs.nixlore.dev>
In-Reply-To: <404906@nixpkgs.nixlore.dev>
References: <404906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404906/commits/db37fa47c448e7cd04618626fcfc88b0874d2e9b
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slack/package.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/sl/slack/package.nix b/pkgs/by-name/sl/slack/package.nix
index 4d6c7bc9d61d..f35536abf26f 100644
--- a/pkgs/by-name/sl/slack/package.nix
+++ b/pkgs/by-name/sl/slack/package.nix
@@ -28,7 +28,6 @@
   libuuid,
   libxcb,
   libxkbcommon,
-  libxshmfence,
   libgbm,
   nspr,
   nss,
@@ -202,16 +201,14 @@ let
 
         # Fix the desktop link
         substituteInPlace $out/share/applications/slack.desktop \
-          --replace /usr/bin/ $out/bin/ \
-          --replace /usr/share/pixmaps/slack.png slack \
-          --replace bin/slack "bin/slack -s"
-      ''
-      + lib.optionalString stdenv.hostPlatform.isLinux ''
+          --replace-fail /usr/bin/ $out/bin/ \
+          --replace-fail /usr/share/pixmaps/slack.png slack \
+          --replace-fail bin/slack "bin/slack -s"
+
         # Prevent Un-blacklist pipewire integration to enable screen sharing on wayland.
         # https://github.com/flathub/com.slack.Slack/issues/101#issuecomment-1807073763
         sed -i -e 's/,"WebRTCPipeWireCapturer"/,"LebRTCPipeWireCapturer"/' $out/lib/slack/resources/app.asar
-      ''
-      + ''
+
         runHook postInstall
       '';
   };
