From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] voxelands: use meta.badPlatforms over meta.broken
Date: Sun, 13 Oct 2024 05:01:30 +0000
Message-ID: <348192.patch.1f501cc347b6@nixpkgs.nixlore.dev>
In-Reply-To: <348192@nixpkgs.nixlore.dev>
References: <348192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348192/commits/1f501cc347b63df9499ccefa84ad14bce8660d65
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/voxelands/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/vo/voxelands/package.nix b/pkgs/by-name/vo/voxelands/package.nix
index b1b30a7e769d..a4376b9f4db4 100644
--- a/pkgs/by-name/vo/voxelands/package.nix
+++ b/pkgs/by-name/vo/voxelands/package.nix
@@ -69,6 +69,9 @@ stdenv.mkDerivation rec {
     license = licenses.gpl3Plus;
     platforms = platforms.linux;
     maintainers = [ ];
-    broken = stdenv.hostPlatform.isAarch64;  # build fails with "libIrrlicht.so: undefined reference to `png_init_filter_functions_neon'"
+    badPlatforms = [
+      # build fails with "libIrrlicht.so: undefined reference to `png_init_filter_functions_neon'"
+      { isAarch64 = true; }
+    ];
   };
 }
