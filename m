From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] libdex: Fix updateScript
Date: Tue, 13 Feb 2024 18:47:47 +0000
Message-ID: <288630.patch.913fa1be3eec@nixpkgs.nixlore.dev>
In-Reply-To: <288630@nixpkgs.nixlore.dev>
References: <288630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288630/commits/913fa1be3eec299dab314b4a88f9630e2901929c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.5.0 is a beta release for GNOME 46.

(cherry picked from commit 9a492fda467eca96ec72ee62bb37ab491304f248)
---
 pkgs/development/libraries/libdex/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/libdex/default.nix b/pkgs/development/libraries/libdex/default.nix
index b5a1ecac0af0..4fe54c049a59 100644
--- a/pkgs/development/libraries/libdex/default.nix
+++ b/pkgs/development/libraries/libdex/default.nix
@@ -53,6 +53,7 @@ stdenv.mkDerivation rec {
 
   passthru.updateScript = gnome.updateScript {
     packageName = "libdex";
+    versionPolicy = "odd-unstable";
   };
 
   meta = with lib; {
