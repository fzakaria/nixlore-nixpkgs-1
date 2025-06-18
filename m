From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tun2socks: 2.5.2-unstable-2024-02-28 -> 2.6.0
Date: Wed, 18 Jun 2025 02:05:07 +0000
Message-ID: <417710.patch.02ab7d2c8754@nixpkgs.nixlore.dev>
In-Reply-To: <417710@nixpkgs.nixlore.dev>
References: <417710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417710/commits/02ab7d2c87545601cb03ce03ad1a148cf39b1ad5
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/xjasonlyu/tun2socks/compare/8c7c9085c21d8be8d18bf79ff547e1f2225842a9...v2.6.0
---
 pkgs/by-name/tu/tun2socks/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/tu/tun2socks/package.nix b/pkgs/by-name/tu/tun2socks/package.nix
index 65d9dd4be456..4ae079992b30 100644
--- a/pkgs/by-name/tu/tun2socks/package.nix
+++ b/pkgs/by-name/tu/tun2socks/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "tun2socks";
-  version = "2.5.2-unstable-2024-02-28";
+  version = "2.6.0";
 
   src = fetchFromGitHub {
     owner = "xjasonlyu";
     repo = "tun2socks";
-    rev = "8c7c9085c21d8be8d18bf79ff547e1f2225842a9";
-    hash = "sha256-LdiCVp6w5yGbFnbArUcjPIwbqFk3zgbbZO1rQNW4w0M=";
+    tag = "v${version}";
+    hash = "sha256-ec4M107BE6MCnW/uz9S83JYJtY9tsQQXDFL98h951DA=";
   };
 
-  vendorHash = "sha256-7x3vVRFFxWhwwelPJ2EV78UTSXIo6bMj3ljVIPTPteg=";
+  vendorHash = "sha256-YAAdyV2p/Ci9RzgVWYXBwR/ctERSQ8SPK7AbwRuUJiI=";
 
   ldflags = [
     "-w"
@@ -24,11 +24,11 @@ buildGoModule rec {
     "-X github.com/xjasonlyu/tun2socks/v2/internal/version.GitCommit=v${version}"
   ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/xjasonlyu/tun2socks";
     description = "tun2socks - powered by gVisor TCP/IP stack";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ nickcao ];
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ nickcao ];
     mainProgram = "tun2socks";
   };
 }
