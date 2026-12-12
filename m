From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] emojify: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 12:26:33 +0000
Message-ID: <601313.patch.2e8aff01f875@nixpkgs.nixlore.dev>
In-Reply-To: <601313@nixpkgs.nixlore.dev>
References: <601313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601313/commits/2e8aff01f8759072f455c5c4d4a24f607a16e6e0
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/em/emojify/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/em/emojify/package.nix b/pkgs/by-name/em/emojify/package.nix
index 44c73b08c1ee..5b5a6b416dea 100644
--- a/pkgs/by-name/em/emojify/package.nix
+++ b/pkgs/by-name/em/emojify/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -15,6 +16,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-6cV+S8wTqJxPGsxiJ3hP6/CYPMWdF3qnz4ddL+F/oJU=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Shebang of bin/emojify
+  buildInputs = [ bashNonInteractive ];
+
   installPhase = ''
     runHook preInstall
     install -Dm755 emojify $out/bin/emojify
