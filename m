From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] jfsw: use meta.badPlatforms over meta.broken
Date: Sun, 13 Oct 2024 05:01:26 +0000
Message-ID: <348192.patch.45ead5f5c3ac@nixpkgs.nixlore.dev>
In-Reply-To: <348192@nixpkgs.nixlore.dev>
References: <348192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348192/commits/45ead5f5c3acec995b4a144c2cf22d210b10cd74
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jf/jfsw/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/jf/jfsw/package.nix b/pkgs/by-name/jf/jfsw/package.nix
index 181b28e06c9d..aca89f25b92d 100644
--- a/pkgs/by-name/jf/jfsw/package.nix
+++ b/pkgs/by-name/jf/jfsw/package.nix
@@ -51,7 +51,9 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2Plus;
     mainProgram = "sw";
     maintainers = with lib.maintainers; [ moody ];
-    broken = stdenv.hostPlatform.isDarwin;
+    badPlatforms = [
+      { isDarwin = true; }
+    ];
     inherit (SDL2.meta) platforms;
   };
 })
