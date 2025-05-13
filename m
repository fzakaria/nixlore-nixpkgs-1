From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] signal-desktop: enable strict deps
Date: Tue, 13 May 2025 22:47:09 +0000
Message-ID: <406886.patch.24c5862fbfec@nixpkgs.nixlore.dev>
In-Reply-To: <406886@nixpkgs.nixlore.dev>
References: <406886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406886/commits/24c5862fbfec51ae6e4bd036c8f664db99670f04
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/si/signal-desktop/package.nix          | 2 ++
 pkgs/by-name/si/signal-desktop/signal-sqlcipher.nix | 1 +
 2 files changed, 3 insertions(+)

diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
index 2ea01cd99c15..84e31366592f 100644
--- a/pkgs/by-name/si/signal-desktop/package.nix
+++ b/pkgs/by-name/si/signal-desktop/package.nix
@@ -84,6 +84,7 @@ let
       hash = "sha256-TuPyRVNFIlR0A4YHMpQsQ6m+lm2fsp79FzQ1P5qqjIc=";
     };
 
+    strictDeps = true;
     nativeBuildInputs = [
       nodejs
       pnpm.configHook
@@ -106,6 +107,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "signal-desktop";
   inherit src version;
 
+  strictDeps = true;
   nativeBuildInputs = [
     nodejs
     pnpm.configHook
diff --git a/pkgs/by-name/si/signal-desktop/signal-sqlcipher.nix b/pkgs/by-name/si/signal-desktop/signal-sqlcipher.nix
index ea394394a43d..225876e18e7c 100644
--- a/pkgs/by-name/si/signal-desktop/signal-sqlcipher.nix
+++ b/pkgs/by-name/si/signal-desktop/signal-sqlcipher.nix
@@ -32,6 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-qT4HM/FRL8qugKKNlMYM/0zgUsC6cDOa9fgd1d4VIrc=";
   };
 
+  strictDeps = true;
   nativeBuildInputs = [
     nodejs
     pnpm.configHook
