From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] wl-screenrec: pin ffmpeg_6
Date: Fri, 12 Jul 2024 18:17:22 +0000
Message-ID: <326618.patch.fa8873cad09c@nixpkgs.nixlore.dev>
In-Reply-To: <326618@nixpkgs.nixlore.dev>
References: <326618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326618/commits/fa8873cad09c310e4f5ff2f69a28f16f212f443b
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From <https://github.com/russelltg/wl-screenrec/blob/v0.1.3/README.md#from-source-using-cargo>:

> Install ffmpeg 6 or later, which is a required dependency. ffmpeg
> 5 may work, but is untested (open an issue or PR if you test with
> ffmpeg 5 so I can update these docs on if it works or not)

I guess it worked…

7.x will need a bump to the ffmpeg-sys-next crate, but see
<https://github.com/russelltg/wl-screenrec/issues/77>.
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 858b353c2c8d..5df3cdaa8d49 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4666,7 +4666,7 @@ with pkgs;
   wl-mirror = callPackage ../tools/wayland/wl-mirror { };
 
   wl-screenrec = callPackage ../tools/wayland/wl-screenrec {
-    ffmpeg = ffmpeg_5;
+    ffmpeg = ffmpeg_6;
   };
 
   wleave = callPackage ../tools/wayland/wleave { };
