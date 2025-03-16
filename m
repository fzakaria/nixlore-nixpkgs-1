From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dash-mpd-cli: use `lib.getBin`
Date: Sun, 16 Mar 2025 18:57:20 +0000
Message-ID: <390456.patch.2fdfdbf8d8fa@nixpkgs.nixlore.dev>
In-Reply-To: <390456@nixpkgs.nixlore.dev>
References: <390456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390456/commits/2fdfdbf8d8facc5e7bb47ce69839ddae1bbf8a96
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dash-mpd-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/da/dash-mpd-cli/package.nix b/pkgs/by-name/da/dash-mpd-cli/package.nix
index 1efd2ff7249c..6a4dfd8729ba 100644
--- a/pkgs/by-name/da/dash-mpd-cli/package.nix
+++ b/pkgs/by-name/da/dash-mpd-cli/package.nix
@@ -52,8 +52,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     wrapProgram $out/bin/dash-mpd-cli \
       --prefix PATH : ${
         lib.makeBinPath [
-          ffmpeg.bin
-          libxslt.bin
+          (lib.getBin ffmpeg)
+          (lib.getBin libxslt)
           shaka-packager-wrapped
         ]
       }
