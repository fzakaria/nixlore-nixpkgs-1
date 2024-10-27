From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hostmux: update postPatch
Date: Sun, 27 Oct 2024 14:12:50 +0000
Message-ID: <351669.patch.12e6376c164b@nixpkgs.nixlore.dev>
In-Reply-To: <351669@nixpkgs.nixlore.dev>
References: <351669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351669/commits/12e6376c164b28f7810294efffeb6d2227883dbf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add changelog to meta
---
 pkgs/tools/misc/hostmux/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/hostmux/default.nix b/pkgs/tools/misc/hostmux/default.nix
index fdaecf38c43b..ce0aa312966c 100644
--- a/pkgs/tools/misc/hostmux/default.nix
+++ b/pkgs/tools/misc/hostmux/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "hukl";
     repo = "hostmux";
-    rev = finalAttrs.version;
+    rev = "refs/tags/${finalAttrs.version}";
     hash = "sha256-Rh8eyKoUydixj+X7muWleZW9u8djCQAyexIfRWIOr0o=";
   };
 
@@ -28,9 +28,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace hostmux \
-      --replace "SSH_CMD=ssh" "SSH_CMD=${openssh}/bin/ssh" \
-      --replace "tmux -2" "${tmux}/bin/tmux -2" \
-      --replace "tmux s" "${tmux}/bin/tmux s"
+      --replace-fail "SSH_CMD=ssh" "SSH_CMD=${openssh}/bin/ssh" \
+      --replace-fail "TMUX_CMD=tmux" "TMUX_CMD=${tmux}/bin/tmux"
   '';
 
   installPhase = ''
@@ -46,6 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Small wrapper script for tmux to easily connect to a series of hosts via ssh and open a split pane for each of the hosts";
     homepage = "https://github.com/hukl/hostmux";
+    changelog = "https://github.com/hukl/hostmux/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
     mainProgram = "hostmux";
     maintainers = with lib.maintainers; [ fernsehmuell ];
