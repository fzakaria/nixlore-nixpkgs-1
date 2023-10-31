From: "FliegendeWurst" <2012gdwu+github@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.youtube-chat: init at 0-unstable-2024-06-08
Date: Tue, 31 Oct 2023 12:45:09 +0000
Message-ID: <264578.patch.cba2ff695603@nixpkgs.nixlore.dev>
In-Reply-To: <264578@nixpkgs.nixlore.dev>
References: <264578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264578/commits/cba2ff695603b32d7d4dc74561a46f769941633d
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/mpv/scripts/default.nix             |  1 +
 .../video/mpv/scripts/youtube-chat.nix        | 41 +++++++++++++++++++
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/applications/video/mpv/scripts/youtube-chat.nix

diff --git a/pkgs/applications/video/mpv/scripts/default.nix b/pkgs/applications/video/mpv/scripts/default.nix
index 4947bf7a4dd1..29db7660b186 100644
--- a/pkgs/applications/video/mpv/scripts/default.nix
+++ b/pkgs/applications/video/mpv/scripts/default.nix
@@ -133,6 +133,7 @@ let
       visualizer = callPackage ./visualizer.nix { };
       vr-reversal = callPackage ./vr-reversal.nix { };
       webtorrent-mpv-hook = callPackage ./webtorrent-mpv-hook.nix { };
+      youtube-chat = callPackage ./youtube-chat.nix { };
       youtube-upnext = callPackage ./youtube-upnext.nix { };
     };
 
diff --git a/pkgs/applications/video/mpv/scripts/youtube-chat.nix b/pkgs/applications/video/mpv/scripts/youtube-chat.nix
new file mode 100644
index 000000000000..d621b92989da
--- /dev/null
+++ b/pkgs/applications/video/mpv/scripts/youtube-chat.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildLua,
+  fetchFromGitHub,
+  yt-dlp,
+}:
+
+buildLua {
+  pname = "youtube-chat";
+  version = "unstable-2024-06-08";
+
+  src = fetchFromGitHub {
+    owner = "BanchouBoo";
+    repo = "mpv-youtube-chat";
+    rev = "4b8d6d5d3ace40d467bc0ed75f3af2a1aefce161";
+    hash = "sha256-uZC7iDYqLUuXnqSLke4j6rLoufc/vFTE6Ehnpu//dxY=";
+  };
+
+  scriptPath = "youtube-chat";
+
+  installPhase = ''
+    runHook preInstall
+    install -D -t $out/share/mpv/scripts/youtube-chat main.lua
+    runHook postInstall
+  '';
+
+  passthru.extraWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ yt-dlp ])
+  ];
+
+  meta = {
+    description = "MPV script to overlay youtube chat on top of a video using yt-dlp";
+    homepage = "https://github.com/BanchouBoo/mpv-youtube-chat";
+    license = lib.licenses.mit;
+    platforms = yt-dlp.meta.platforms;
+    maintainers = with lib.maintainers; [ fliegendewurst ];
+  };
+}
