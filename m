From: "kaeeraa" <kaeeraa@nebula-nook.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ayugram-desktop: 5.10.3 -> 5.11.1
Date: Sat, 01 Mar 2025 20:29:03 +0000
Message-ID: <386201.patch.e4331b5e6d74@nixpkgs.nixlore.dev>
In-Reply-To: <386201@nixpkgs.nixlore.dev>
References: <386201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386201/commits/e4331b5e6d746d766b5e55c6d555f78f6c96cd3e
X-GitHub-Login: fractal-l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: kaeeraa <kaeeraa@nebula-nook.ru>
---
 pkgs/by-name/ay/ayugram-desktop/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ay/ayugram-desktop/package.nix b/pkgs/by-name/ay/ayugram-desktop/package.nix
index d48e1142458e..b2766d9591f0 100644
--- a/pkgs/by-name/ay/ayugram-desktop/package.nix
+++ b/pkgs/by-name/ay/ayugram-desktop/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  nix-update-script,
   telegram-desktop,
   withWebkit ? true,
 }:
@@ -12,16 +13,18 @@ telegram-desktop.override {
   unwrapped = telegram-desktop.unwrapped.overrideAttrs (
     finalAttrs: previousAttrs: {
       pname = "ayugram-desktop-unwrapped";
-      version = "5.10.3";
+      version = "5.11.1";
 
       src = fetchFromGitHub {
         owner = "AyuGram";
         repo = "AyuGramDesktop";
         tag = "v${finalAttrs.version}";
-        hash = "sha256-ieHIBBm97ZZ+5EK4k3QTkhrazHnhiLNXpQoQFtzn8KY=";
+        hash = "sha256-AiMPbcEvbyhGd1V9mg95Q+mLrBH0DqTEFpC3D9ziCy8=";
         fetchSubmodules = true;
       };
 
+      passthru.updateScript = nix-update-script { };
+
       meta = previousAttrs.meta // {
         mainProgram = if stdenv.hostPlatform.isLinux then "ayugram-desktop" else "AyuGram";
         description = "Desktop Telegram client with good customization and Ghost mode";
