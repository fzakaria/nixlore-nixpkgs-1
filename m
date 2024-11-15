From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] folly: refine `meta.platforms`
Date: Fri, 15 Nov 2024 16:37:45 +0000
Message-ID: <356219.patch.5ee21f2961c4@nixpkgs.nixlore.dev>
In-Reply-To: <356219@nixpkgs.nixlore.dev>
References: <356219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356219/commits/5ee21f2961c40dcd33d032c6b0fd0164098f1ea1
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/folly/package.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/fo/folly/package.nix b/pkgs/by-name/fo/folly/package.nix
index 0ca78d23bb17..a95eebe71317 100644
--- a/pkgs/by-name/fo/folly/package.nix
+++ b/pkgs/by-name/fo/folly/package.nix
@@ -121,12 +121,8 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/facebook/folly";
     license = lib.licenses.asl20;
     # 32bit is not supported: https://github.com/facebook/folly/issues/103
-    platforms = [
-      "x86_64-linux"
-      "x86_64-darwin"
-      "aarch64-darwin"
-      "aarch64-linux"
-    ];
+    platforms = lib.platforms.unix;
+    badPlatforms = [ lib.systems.inspect.patterns.is32bit ];
     maintainers = with lib.maintainers; [
       abbradar
       pierreis
