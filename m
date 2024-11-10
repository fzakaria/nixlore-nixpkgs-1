From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] typos: add passthru.tests.version
Date: Sun, 10 Nov 2024 13:09:00 +0000
Message-ID: <354982.patch.1f983dbc4776@nixpkgs.nixlore.dev>
In-Reply-To: <354982@nixpkgs.nixlore.dev>
References: <354982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354982/commits/1f983dbc47767a90b62f4e64fae6284d8b75a3ab
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

typos: avoid multi-line style
typos: simplify version test with the default values

Co-authored-by: Pol Dellaiera <pol.dellaiera@protonmail.com>
Co-authored-by: Isabel <isabel@isabelroses.com>
---
 pkgs/by-name/ty/typos/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ty/typos/package.nix b/pkgs/by-name/ty/typos/package.nix
index 69daacd13866..03c593cdbe44 100644
--- a/pkgs/by-name/ty/typos/package.nix
+++ b/pkgs/by-name/ty/typos/package.nix
@@ -2,6 +2,8 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  testers,
+  typos,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -17,6 +19,10 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-WuYAE2msctMf+7C1h5pNGyjrEInnT6PxfZ94bZhzB5w=";
 
+  passthru = {
+    tests.version = testers.testVersion { package = typos; };
+  };
+
   meta = with lib; {
     description = "Source code spell checker";
     mainProgram = "typos";
