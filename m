From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] jellyfin-ffmpeg: document ffmpeg build flag policy
Date: Sun, 10 Nov 2024 07:27:58 +0000
Message-ID: <354936.patch.84bf3ccfdfde@nixpkgs.nixlore.dev>
In-Reply-To: <354936@nixpkgs.nixlore.dev>
References: <354936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354936/commits/84bf3ccfdfde4464899213f2e109c0a98c4628b1
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jellyfin-ffmpeg/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/je/jellyfin-ffmpeg/package.nix b/pkgs/by-name/je/jellyfin-ffmpeg/package.nix
index 31da515be815..f667b9de6ab2 100644
--- a/pkgs/by-name/je/jellyfin-ffmpeg/package.nix
+++ b/pkgs/by-name/je/jellyfin-ffmpeg/package.nix
@@ -19,8 +19,11 @@ in
 
   ffmpegVariant = "barebones";
 
-  # https://github.com/NixOS/nixpkgs/pull/354936#issuecomment-2466628369
+  # These flags are intended to be the exact same as upstream's which can be
+  # found here:
   # https://github.com/jellyfin/jellyfin-ffmpeg/blob/jellyfin/debian/rules
+  # Please update these when upstream changes them.
+
   # --enable-gmp # not supported by our ffmpeg drv
   withDoc = false;
   buildFfplay = false;
