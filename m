From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mint-artwork: Run {pre,post}Install hooks
Date: Mon, 20 Jan 2025 01:27:55 +0000
Message-ID: <375210.patch.18e0dfbfe93c@nixpkgs.nixlore.dev>
In-Reply-To: <375210@nixpkgs.nixlore.dev>
References: <375210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375210/commits/18e0dfbfe93c2d7d5ac4f53e9271aafb91705e7a
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes building cinnamon-gsettings-overrides (because
of the glibPreFixupPhase -> glibPostInstallHook change).

https://hydra.nixos.org/build/286038354/nixlog/1
---
 pkgs/by-name/mi/mint-artwork/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/mi/mint-artwork/package.nix b/pkgs/by-name/mi/mint-artwork/package.nix
index 61e5f7f005d7..8f5c843cf17c 100644
--- a/pkgs/by-name/mi/mint-artwork/package.nix
+++ b/pkgs/by-name/mi/mint-artwork/package.nix
@@ -23,6 +23,8 @@ stdenv.mkDerivation rec {
   ];
 
   installPhase = ''
+    runHook preInstall
+
     mkdir $out
 
     # note: we fuck up a bunch of stuff but idc
@@ -37,6 +39,8 @@ stdenv.mkDerivation rec {
 
     mv etc $out/etc
     mv usr/share $out/share
+
+    runHook postInstall
   '';
 
   meta = with lib; {
