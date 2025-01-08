From: "Adam Curtis" <adam.curtis.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discord-rpc: patch to add unreleased PR discord-rpc#387
Date: Wed, 08 Jan 2025 21:01:53 +0000
Message-ID: <372219.patch.c3f9a8bfcd15@nixpkgs.nixlore.dev>
In-Reply-To: <372219@nixpkgs.nixlore.dev>
References: <372219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372219/commits/c3f9a8bfcd150f056bff4366568c27f9c38dae05
X-GitHub-Login: kallisti-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/discord/discord-rpc/pull/387
---
 pkgs/development/libraries/discord-rpc/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/libraries/discord-rpc/default.nix b/pkgs/development/libraries/discord-rpc/default.nix
index c9c007adb8c6..7b85ec1a18d6 100644
--- a/pkgs/development/libraries/discord-rpc/default.nix
+++ b/pkgs/development/libraries/discord-rpc/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   rapidjson,
   AppKit,
@@ -32,6 +33,15 @@ stdenv.mkDerivation rec {
     "-DBUILD_EXAMPLES=${lib.boolToString buildExamples}"
   ];
 
+  patches = [
+    # Adds unreleased PR https://github.com/discord/discord-rpc/pull/387
+    (fetchpatch {
+      name = "0001-Update-.clang-format.patch";
+      url = "https://github.com/discord/discord-rpc/commit/dc26645316a1996a10995d9f5fae53ca1caddade.patch";
+      hash = "sha256-geofgXwfbDsvsYCz92IVFrdvBDiGvMBiFd3GEbsdoHU=";
+    })
+  ];
+
   meta = with lib; {
     description = "Official library to interface with the Discord client";
     homepage = "https://github.com/discordapp/discord-rpc";
