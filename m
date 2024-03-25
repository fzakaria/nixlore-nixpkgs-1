From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/19] k2pdfopt: properly run unpackPhase
Date: Mon, 25 Mar 2024 23:26:25 +0000
Message-ID: <299045.patch.98ae08c059cc@nixpkgs.nixlore.dev>
In-Reply-To: <299045@nixpkgs.nixlore.dev>
References: <299045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299045/commits/98ae08c059cc0c7e91188bf62e9da1ef43c1a2c6
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Run unpackPhase even if it is not a Bash function.
---
 pkgs/applications/misc/k2pdfopt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/k2pdfopt/default.nix b/pkgs/applications/misc/k2pdfopt/default.nix
index 0bb01c38712f..64e61227015b 100644
--- a/pkgs/applications/misc/k2pdfopt/default.nix
+++ b/pkgs/applications/misc/k2pdfopt/default.nix
@@ -36,7 +36,7 @@ let
   # Create a patch against src based on changes applied in patchCommands
   mkPatch = { name, src, patchCommands }: runCommand "${name}-k2pdfopt.patch" { inherit src; } ''
     source $stdenv/setup
-    unpackPhase
+    eval "''${unpackPhase:-unpackPhase}"
 
     orig=$sourceRoot
     new=$sourceRoot-modded
