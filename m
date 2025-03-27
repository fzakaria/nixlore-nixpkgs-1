From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swaylock-plugin: unstable-2025-01-28 -> 1.8.2
Date: Thu, 27 Mar 2025 01:41:06 +0000
Message-ID: <393581.patch.b50a8df2e78a@nixpkgs.nixlore.dev>
In-Reply-To: <393581@nixpkgs.nixlore.dev>
References: <393581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393581/commits/b50a8df2e78adb806d5b34d4cbbf117685daa22a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swaylock-plugin/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sw/swaylock-plugin/package.nix b/pkgs/by-name/sw/swaylock-plugin/package.nix
index 4e4e7fa258e7..74b444e2c763 100644
--- a/pkgs/by-name/sw/swaylock-plugin/package.nix
+++ b/pkgs/by-name/sw/swaylock-plugin/package.nix
@@ -21,14 +21,14 @@
   wayland-scanner,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "swaylock-plugin";
-  version = "unstable-2025-01-28";
+  version = "1.8.2";
   src = fetchFromGitHub {
     owner = "mstoeckl";
     repo = "swaylock-plugin";
-    rev = "ac02c528bce8f529f33c85065d77eac1aceccbe5";
-    hash = "sha256-e4iQ7yCPkkJBpgD0aE94lsID8v3kXhr7YmAszfFi7zA=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-Wj5//yTZQMq6ummKSVsCJjSRcVHw2VgAhVbihXBm/qQ=";
   };
 
   strictDeps = true;
@@ -85,4 +85,4 @@ stdenv.mkDerivation {
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ picnoir ];
   };
-}
+})
