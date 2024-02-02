From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] signal-desktop-beta: fix `meta.platforms`
Date: Fri, 02 Feb 2024 07:03:12 +0000
Message-ID: <285709.patch.486c8a248ac0@nixpkgs.nixlore.dev>
In-Reply-To: <285709@nixpkgs.nixlore.dev>
References: <285709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285709/commits/486c8a248ac0ebbc6d5931e10889bee0b7e9ad53
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/signal-desktop-beta/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/signal-desktop-beta/package.nix b/pkgs/by-name/si/signal-desktop-beta/package.nix
index 1539dd910544..c81fc800cf97 100644
--- a/pkgs/by-name/si/signal-desktop-beta/package.nix
+++ b/pkgs/by-name/si/signal-desktop-beta/package.nix
@@ -1,8 +1,8 @@
 { callPackage }:
-callPackage ./generic.nix { } rec {
+(callPackage ./generic.nix { } rec {
   pname = "signal-desktop-beta";
   dir = "Signal Beta";
   version = "6.44.0-beta.1";
   url = "https://updates.signal.org/desktop/apt/pool/s/signal-desktop-beta/signal-desktop-beta_${version}_amd64.deb";
   hash = "sha256-SW/br1k7lO0hQngST0qV9Qol1hA9f1NZe86A5uyYhcI=";
-}
+}).overrideAttrs { meta.platforms = [ "x86_64-linux" ]; }
