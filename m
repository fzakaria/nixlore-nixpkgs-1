From: "Niklas Choinowski" <niklas.choinowski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] update nvidia-x11 default.nix to use 'production' for stable version on non-i686-linux systems
Date: Mon, 16 Dec 2024 22:09:02 +0000
Message-ID: <365711.patch.30243916f7be@nixpkgs.nixlore.dev>
In-Reply-To: <365711@nixpkgs.nixlore.dev>
References: <365711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365711/commits/30243916f7becbfa81f33880c336601c69067224
X-GitHub-Login: v3rm1n0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nvidia-x11/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
index 129c672151f1..ead26a0d1296 100644
--- a/pkgs/os-specific/linux/nvidia-x11/default.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/default.nix
@@ -37,7 +37,7 @@ rec {
   # Branch/Maturity data - http://people.freedesktop.org/~aplattner/nvidia-versions.txt
 
   # Policy: use the highest stable version as the default (on our master).
-  stable = if stdenv.hostPlatform.system == "i686-linux" then legacy_390 else latest;
+  stable = if stdenv.hostPlatform.system == "i686-linux" then legacy_390 else production;
 
   production = generic {
     version = "550.135";
