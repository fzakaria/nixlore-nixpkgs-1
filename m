From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pinact: simplify testers.testVersion
Date: Wed, 06 Nov 2024 11:56:17 +0000
Message-ID: <353998.patch.a058f359f8d2@nixpkgs.nixlore.dev>
In-Reply-To: <353998@nixpkgs.nixlore.dev>
References: <353998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353998/commits/a058f359f8d2387d67ef4db84df5ccdb6239147d
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pinact/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/pi/pinact/package.nix b/pkgs/by-name/pi/pinact/package.nix
index a61fc15c3ce0..0e39b2208bee 100644
--- a/pkgs/by-name/pi/pinact/package.nix
+++ b/pkgs/by-name/pi/pinact/package.nix
@@ -25,8 +25,6 @@ buildGoModule {
 
   passthru.tests.version = testers.testVersion {
     package = pinact;
-    command = "pinact --version";
-    version = src.rev;
   };
 
   ldflags = [
