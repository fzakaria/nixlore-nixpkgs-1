From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] mpvScripts: refactor using the new `runtime-dependency` option
Date: Sun, 09 Mar 2025 17:15:56 +0000
Message-ID: <388475.patch.c8f9ba679773@nixpkgs.nixlore.dev>
In-Reply-To: <388475@nixpkgs.nixlore.dev>
References: <388475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388475/commits/c8f9ba67977363a5f6a63e0789546fb2bcedc76f
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/scripts/mpv-notify-send.nix | 7 +------
 pkgs/applications/video/mpv/scripts/thumbfast.nix       | 7 +------
 2 files changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/video/mpv/scripts/mpv-notify-send.nix b/pkgs/applications/video/mpv/scripts/mpv-notify-send.nix
index fa148c3cde2a..d020e81260d7 100644
--- a/pkgs/applications/video/mpv/scripts/mpv-notify-send.nix
+++ b/pkgs/applications/video/mpv/scripts/mpv-notify-send.nix
@@ -17,12 +17,7 @@ buildLua rec {
     hash = "sha256-H8WIKfQnle27eiwnz2sxC8D1EwQplY4N7Qg5+c1e/uU=";
   };
 
-  passthru.extraWrapperArgs = [
-    "--prefix"
-    "PATH"
-    ":"
-    (lib.makeBinPath [ libnotify ])
-  ];
+  runtime-dependencies = [ libnotify ];
 
   passthru.updateScript = unstableGitUpdater { };
 
diff --git a/pkgs/applications/video/mpv/scripts/thumbfast.nix b/pkgs/applications/video/mpv/scripts/thumbfast.nix
index 5dd0fc8c673c..c5056b994081 100644
--- a/pkgs/applications/video/mpv/scripts/thumbfast.nix
+++ b/pkgs/applications/video/mpv/scripts/thumbfast.nix
@@ -18,12 +18,7 @@ buildLua {
   };
   passthru.updateScript = unstableGitUpdater { };
 
-  passthru.extraWrapperArgs = [
-    "--prefix"
-    "PATH"
-    ":"
-    (lib.makeBinPath [ mpv-unwrapped ])
-  ];
+  runtime-dependencies = [ mpv-unwrapped ];
 
   meta = {
     description = "High-performance on-the-fly thumbnailer for mpv";
