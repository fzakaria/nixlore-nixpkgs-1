From: "Mathew Polzin" <matt.polzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] protoc-gen-elixir: fix unpatched escript binary
Date: Mon, 24 Mar 2025 03:52:19 +0000
Message-ID: <392617.patch.0bded101defe@nixpkgs.nixlore.dev>
In-Reply-To: <392617@nixpkgs.nixlore.dev>
References: <392617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392617/commits/0bded101defee4c3208fc1def80fe441eccb2476
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The result of `mix do escript.build` is a script with a shebang
referring to the `escript` binary. Previously, this shebang was being
left alone. This commit causes the shebang to be patched.
---
 pkgs/by-name/pr/protoc-gen-elixir/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/protoc-gen-elixir/package.nix b/pkgs/by-name/pr/protoc-gen-elixir/package.nix
index 8e62c516bf7d..b51076f75f0f 100644
--- a/pkgs/by-name/pr/protoc-gen-elixir/package.nix
+++ b/pkgs/by-name/pr/protoc-gen-elixir/package.nix
@@ -4,7 +4,10 @@
   lib,
   nix-update-script,
 }:
-beamPackages.mixRelease rec {
+let
+  inherit (beamPackages) mixRelease fetchMixDeps erlang;
+in
+mixRelease rec {
   pname = "protoc-gen-elixir";
   version = "0.14.1";
 
@@ -15,13 +18,15 @@ beamPackages.mixRelease rec {
     hash = "sha256-SbwjOFTyN3euMNXkuIP49zNqoXmD8611IXgqPwqfuFU=";
   };
 
-  mixFodDeps = beamPackages.fetchMixDeps {
+  mixFodDeps = fetchMixDeps {
     inherit version src;
     pname = "protoc-gen-elixir-deps";
 
     hash = "sha256-T1uL3xXXmCkobJJhS3p6xMrJUyiim3AMwaG87/Ix7A8=";
   };
 
+  buildInputs = [ erlang ];
+
   postBuild = ''
     mix do escript.build
   '';
