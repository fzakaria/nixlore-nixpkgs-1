From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] Added alsa and jack2 as runtime deps and lib paths for wrapper.
Date: Sat, 11 Jan 2025 17:31:47 +0000
Message-ID: <372991.patch.012573a9901f@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/012573a9901fd7ad9ab45fd944ed1f698d552177
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webcord/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/we/webcord/package.nix b/pkgs/by-name/we/webcord/package.nix
index 8c376b19fe65..85652bee9678 100644
--- a/pkgs/by-name/we/webcord/package.nix
+++ b/pkgs/by-name/we/webcord/package.nix
@@ -7,6 +7,8 @@
   xdg-utils,
   electron,
   makeDesktopItem,
+  jack2,
+  alsa-lib
 }:
 
 buildNpmPackage rec {
@@ -25,6 +27,8 @@ buildNpmPackage rec {
   nativeBuildInputs = [
     copyDesktopItems
     python3
+    jack2
+    alsa-lib
   ];
 
   # npm install will error when electron tries to download its binary
