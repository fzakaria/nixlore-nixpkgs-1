From: "Zhong Jianxin" <azuwis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] recoll: Workaround build problem by pining ninja to 1.11
Date: Mon, 24 Mar 2025 11:32:44 +0000
Message-ID: <392687.patch.28aef8f70f04@nixpkgs.nixlore.dev>
In-Reply-To: <392687@nixpkgs.nixlore.dev>
References: <392687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392687/commits/28aef8f70f047c4994cedd6d61dc1510b78d707f
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/search/recoll/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/search/recoll/default.nix b/pkgs/applications/search/recoll/default.nix
index bad287cc9153..3891cd3e52be 100644
--- a/pkgs/applications/search/recoll/default.nix
+++ b/pkgs/applications/search/recoll/default.nix
@@ -24,7 +24,7 @@
   lyx,
   makeWrapper,
   meson,
-  ninja,
+  ninja_1_11,
   perl,
   perlPackages,
   pkg-config,
@@ -122,7 +122,7 @@ mkDerivation rec {
     [
       makeWrapper
       meson
-      ninja
+      ninja_1_11
       pkg-config
       which
     ]
@@ -202,7 +202,7 @@ mkDerivation rec {
     ln -s ../Applications/recoll.app/Contents/MacOS/recoll $out/bin/recoll
   '';
 
-  enableParallelBuilding = false; # XXX: -j44 tried linking befoire librecoll had been created
+  enableParallelBuilding = true;
 
   meta = with lib; {
     description = "Full-text search tool";
