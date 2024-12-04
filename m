From: "hand7s" <117505144+s0me1newithhand7s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zapret: 67 -> 69.5
Date: Wed, 04 Dec 2024 07:25:05 +0000
Message-ID: <361681.patch.b0ee9e616d8f@nixpkgs.nixlore.dev>
In-Reply-To: <361681@nixpkgs.nixlore.dev>
References: <361681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361681/commits/b0ee9e616d8fda45a9673e59ad4332598ee482c6
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  zapret: 67 -> 69.5
  Co-authored-by: Nishimara <me@nishimara.com>
---
 pkgs/by-name/za/zapret/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/za/zapret/package.nix b/pkgs/by-name/za/zapret/package.nix
index 470f65d1b267..63d4e4f47e7c 100644
--- a/pkgs/by-name/za/zapret/package.nix
+++ b/pkgs/by-name/za/zapret/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  nix-update-script,
 
   libcap,
   zlib,
@@ -15,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zapret";
-  version = "67";
+  version = "69.5";
 
   src = fetchFromGitHub {
     owner = "bol-van";
     repo = "zapret";
     rev = "refs/tags/v${finalAttrs.version}";
-    hash = "sha256-4TgM0NkvVvdSEJ01SULu+GqpfqokTTErHAt3QkxkLIs=";
+    hash = "sha256-3wFNXtx9Yt40ahlikHbQWh2fUtJZrCNkqgJF1C+fsDo=";
   };
 
   buildInputs = [ libcap zlib libnetfilter_queue libnfnetlink ];
@@ -73,9 +74,12 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "DPI bypass multi platform";
     homepage = "https://github.com/bol-van/zapret";
+    changelog = "https://github.com/bol-van/zapret/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ nishimara ];
     mainProgram = "zapret";
