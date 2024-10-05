From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] fcitx5-mozc: attempt to fix tests
Date: Sat, 05 Oct 2024 14:27:06 +0000
Message-ID: <346680.patch.65648a8f164e@nixpkgs.nixlore.dev>
In-Reply-To: <346680@nixpkgs.nixlore.dev>
References: <346680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346680/commits/65648a8f164edcfd0c177a2feca343f96ff9b383
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: h7x4 <h7x4@nani.wtf>
---
 pkgs/by-name/fc/fcitx5-mozc/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fc/fcitx5-mozc/package.nix b/pkgs/by-name/fc/fcitx5-mozc/package.nix
index b455db820e84..43535fd93545 100644
--- a/pkgs/by-name/fc/fcitx5-mozc/package.nix
+++ b/pkgs/by-name/fc/fcitx5-mozc/package.nix
@@ -9,6 +9,7 @@
   nixosTests,
   pkg-config,
   python3,
+  stdenv,
   unzip,
 }:
 
@@ -122,7 +123,7 @@ buildBazelPackage {
     '';
   };
 
-  passthru.tests = {
+  passthru.tests = lib.optionalAttrs stdenv.hostPlatform.isLinux {
     inherit (nixosTests) fcitx5;
   };
 
