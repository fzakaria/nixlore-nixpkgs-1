From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] next-ls: unpin erlang and elixir
Date: Thu, 26 Dec 2024 14:58:11 +0000
Message-ID: <368356.patch.e187a6e9f53a@nixpkgs.nixlore.dev>
In-Reply-To: <368356@nixpkgs.nixlore.dev>
References: <368356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368356/commits/e187a6e9f53aa5096083fed0dce051c2d3e3b498
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/next-ls/package.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ne/next-ls/package.nix b/pkgs/by-name/ne/next-ls/package.nix
index 07e4b8cb7b40..90dd466ffb59 100644
--- a/pkgs/by-name/ne/next-ls/package.nix
+++ b/pkgs/by-name/ne/next-ls/package.nix
@@ -1,15 +1,10 @@
 {
   lib,
 
-  beam_minimal,
+  beamPackages,
   fetchFromGitHub,
 }:
 
-let
-  beamPackages = beam_minimal.packages.erlang_27;
-  elixir = beamPackages.elixir_1_17;
-in
-
 beamPackages.mixRelease rec {
   pname = "next-ls";
   version = "0.23.2";
@@ -22,14 +17,11 @@ beamPackages.mixRelease rec {
   };
 
   mixFodDeps = beamPackages.fetchMixDeps {
-    inherit src version elixir;
+    inherit src version;
     pname = "next-ls-deps";
     hash = "sha256-4Rt5Q0fX+fbncvxyXdpIhgEvn9VYX/QDxDdnbanT21Q=";
   };
 
-  inherit elixir;
-  inherit (beamPackages) erlang;
-
   removeCookie = false;
 
   # replace installPhase to change release target
