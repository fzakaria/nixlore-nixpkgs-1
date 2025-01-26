From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mono: mark cross as broken
Date: Sun, 26 Jan 2025 13:57:08 +0000
Message-ID: <376976.patch.452816f96322@nixpkgs.nixlore.dev>
In-Reply-To: <376976@nixpkgs.nixlore.dev>
References: <376976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376976/commits/452816f963227be82d2eb223ee84edc8455d4bbf
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/mono/generic.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/mono/generic.nix b/pkgs/development/compilers/mono/generic.nix
index ffa2d78bab18..087d79cd04cc 100644
--- a/pkgs/development/compilers/mono/generic.nix
+++ b/pkgs/development/compilers/mono/generic.nix
@@ -129,11 +129,15 @@ stdenv.mkDerivation rec {
   inherit enableParallelBuilding;
 
   meta = with lib; {
-    # Per nixpkgs#151720 the build failures for aarch64-darwin are fixed since 6.12.0.129
+    # Per nixpkgs#151720 the build failures for aarch64-darwin are fixed since 6.12.0.129.
+    # Cross build is broken due to attempt to execute cert-sync built for the host.
     broken =
-      stdenv.hostPlatform.isDarwin
-      && stdenv.hostPlatform.isAarch64
-      && lib.versionOlder version "6.12.0.129";
+      (
+        stdenv.hostPlatform.isDarwin
+        && stdenv.hostPlatform.isAarch64
+        && lib.versionOlder version "6.12.0.129"
+      )
+      || !stdenv.buildPlatform.canExecute stdenv.hostPlatform;
     homepage = "https://mono-project.com/";
     description = "Cross platform, open source .NET development framework";
     platforms = with platforms; darwin ++ linux;
