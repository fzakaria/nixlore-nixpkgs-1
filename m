From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dash-mpd-cli: set `passthru.updateScript`
Date: Sun, 30 Mar 2025 22:27:20 +0000
Message-ID: <394743.patch.6bc3977fe530@nixpkgs.nixlore.dev>
In-Reply-To: <394743@nixpkgs.nixlore.dev>
References: <394743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394743/commits/6bc3977fe530cd07b7ab4ec9c3e1357d53e9739b
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dash-mpd-cli/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/da/dash-mpd-cli/package.nix b/pkgs/by-name/da/dash-mpd-cli/package.nix
index 6a4dfd8729ba..e34c1b4012ed 100644
--- a/pkgs/by-name/da/dash-mpd-cli/package.nix
+++ b/pkgs/by-name/da/dash-mpd-cli/package.nix
@@ -8,6 +8,7 @@
   ffmpeg,
   libxslt,
   shaka-packager,
+  nix-update-script,
 }:
 
 let
@@ -59,6 +60,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
       }
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Download media content from a DASH-MPEG or DASH-WebM MPD manifest";
     longDescription = ''
