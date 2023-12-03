From: "arthsmn" <arth.sh@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] wl-screenrec: fix build by setting ffmpeg to version 5
Date: Sun, 03 Dec 2023 18:55:14 +0000
Message-ID: <271905.patch.41d6390f917d@nixpkgs.nixlore.dev>
In-Reply-To: <271905@nixpkgs.nixlore.dev>
References: <271905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271905/commits/41d6390f917dded4952337ea4abeb007d3930d7c
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7a47288afcc1..a937b944f9e9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4826,7 +4826,9 @@ with pkgs;
 
   wl-mirror = callPackage ../tools/wayland/wl-mirror { };
 
-  wl-screenrec = callPackage ../tools/wayland/wl-screenrec { };
+  wl-screenrec = callPackage ../tools/wayland/wl-screenrec {
+    ffmpeg = ffmpeg_5;
+  };
 
   wleave = callPackage ../tools/wayland/wleave { };
 
