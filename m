From: "Ilya Fedin" <fedin-ilja2010@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] kotatogram-desktop: fix changelog link
Date: Sat, 02 Nov 2024 20:52:40 +0000
Message-ID: <353214.patch.ca8eb1e29d14@nixpkgs.nixlore.dev>
In-Reply-To: <353214@nixpkgs.nixlore.dev>
References: <353214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353214/commits/ca8eb1e29d1457cab21edc7821e3ed9e5624d12d
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../telegram/kotatogram-desktop/default.nix                | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
index aa2d68f2b667..1ee0f49ca0d1 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
@@ -7,6 +7,9 @@
 , yasm
 }:
 
+let
+  version = "1.4.9";
+in
 (libsForQt5.callPackage ../telegram-desktop/default.nix {
   inherit stdenv;
 
@@ -30,7 +33,7 @@
   withWebKitGTK = false;
 }).overrideAttrs {
   pname = "kotatogram-desktop";
-  version = "1.4.9-unstable-2024-09-27";
+  version = "${version}-unstable-2024-09-27";
 
   src = fetchFromGitHub {
     owner = "kotatogram";
@@ -62,7 +65,7 @@
     license = licenses.gpl3Only;
     platforms = platforms.all;
     homepage = "https://kotatogram.github.io";
-    changelog = "https://github.com/kotatogram/kotatogram-desktop/releases/tag/k{version}";
+    changelog = "https://github.com/kotatogram/kotatogram-desktop/releases/tag/k${version}";
     maintainers = with maintainers; [ ilya-fedin ];
     mainProgram = if stdenv.hostPlatform.isLinux then "kotatogram-desktop" else "Kotatogram";
   };
