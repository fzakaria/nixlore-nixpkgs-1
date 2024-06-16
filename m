From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] media-downloader: disable automatically update
Date: Sun, 16 Jun 2024 20:23:21 +0000
Message-ID: <320357.patch.8a862af4610a@nixpkgs.nixlore.dev>
In-Reply-To: <320357@nixpkgs.nixlore.dev>
References: <320357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320357/commits/8a862af4610a6c8183040002be7a0dec1aa1e0b6
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/media-downloader/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/me/media-downloader/package.nix b/pkgs/by-name/me/media-downloader/package.nix
index bb4375f467cb..6beb44fda24d 100644
--- a/pkgs/by-name/me/media-downloader/package.nix
+++ b/pkgs/by-name/me/media-downloader/package.nix
@@ -21,6 +21,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-ykPYxRgzKZrA0KwS1FoxZOkSL+7TbLgy0yLfs7Iqpf4=";
   };
 
+  # Disable automatically updating extensions when starting the program because this will
+  # invalidate the dependence on extensions and may cause potential security issues
+  # Can still be enabled in Configure > Actions At Startup
+  postPatch = ''
+    substituteInPlace src/settings.cpp \
+      --replace-fail '"ShowVersionInfoAndAutoDownloadUpdates",true' '"ShowVersionInfoAndAutoDownloadUpdates",false' \
+  '';
+
   nativeBuildInputs = [
     cmake
     libsForQt5.wrapQtAppsHook
