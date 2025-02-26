From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discrete-scroll: minor fixes
Date: Wed, 26 Feb 2025 23:17:42 +0000
Message-ID: <385412.patch.9aaef07c4dba@nixpkgs.nixlore.dev>
In-Reply-To: <385412@nixpkgs.nixlore.dev>
References: <385412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385412/commits/9aaef07c4dbac7f9c9718bf2fde345e3de6ff694
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/discrete-scroll/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/di/discrete-scroll/package.nix b/pkgs/by-name/di/discrete-scroll/package.nix
index f3b0f1c98109..937a5d5b19d1 100644
--- a/pkgs/by-name/di/discrete-scroll/package.nix
+++ b/pkgs/by-name/di/discrete-scroll/package.nix
@@ -23,15 +23,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   installPhase = ''
     runHook preInstall
-    install -Dm755 a.out $out/bin/discretescroll
+    install -Dm555 a.out $out/bin/discretescroll
     runHook postInstall
   '';
 
   meta = {
-    description = "Fix for OS X's scroll wheel problem";
+    description = "Fix for macOS's unnecessary scroll wheel acceleration";
     homepage = "https://github.com/emreyolcu/discrete-scroll";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ bb2020 ];
     platforms = lib.platforms.darwin;
+    maintainers = with lib.maintainers; [ bb2020 ];
   };
 })
