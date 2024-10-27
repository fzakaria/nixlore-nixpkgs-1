From: "Udo Sauer" <udo.sauer@bevuta.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] hostmux: 1.4.0 -> 1.4.1
Date: Sun, 27 Oct 2024 12:16:47 +0000
Message-ID: <351639.patch.2255eb20fc4f@nixpkgs.nixlore.dev>
In-Reply-To: <351639@nixpkgs.nixlore.dev>
References: <351639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351639/commits/2255eb20fc4f58ab609f4d5c95d8be40563b2167
X-GitHub-Login: fernsehmuell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

update version and adjust replacing the tmux variable, due to changes in the script
---
 pkgs/tools/misc/hostmux/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/misc/hostmux/default.nix b/pkgs/tools/misc/hostmux/default.nix
index 62be6e821306..ac282c9f55ca 100644
--- a/pkgs/tools/misc/hostmux/default.nix
+++ b/pkgs/tools/misc/hostmux/default.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hostmux";
-  version = "1.4.0";
+  version = "1.4.1";
 
   src = fetchFromGitHub {
     owner = "hukl";
     repo = "hostmux";
     rev = finalAttrs.version;
-    hash = "sha256-odN7QFsU3MsWW8VabVjZH+8+AUFOUio8eF9ORv9iPEA=";
+    hash = "sha256-Rh8eyKoUydixj+X7muWleZW9u8djCQAyexIfRWIOr0o=";
   };
 
   nativeBuildInputs = [
@@ -29,9 +29,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace hostmux \
-      --replace "SSH_CMD=ssh" "SSH_CMD=${openssh}/bin/ssh" \
-      --replace "tmux -2" "${tmux}/bin/tmux -2" \
-      --replace "tmux s" "${tmux}/bin/tmux s"
+      --replace "SSH_CMD=ssh" "SSH_CMD=${lib.getExe openssh}" \
+      --replace "TMUX_CMD=tmux" "TMUX_CMD=${lib.getExe tmux}"
   '';
 
   installPhase = ''
