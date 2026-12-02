From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] isabelle: only run checkPhase on platforms with z3
Date: Wed, 02 Dec 2026 22:02:39 +0000
Message-ID: <596822.patch.4035ec0f3c93@nixpkgs.nixlore.dev>
In-Reply-To: <596822@nixpkgs.nixlore.dev>
References: <596822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596822/commits/4035ec0f3c93681ec4e84245096f6540b8a85575
X-GitHub-Login: ETCaton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: #577820 (on darwin)
---
 pkgs/by-name/is/isabelle/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index 277fa5e14b7d..8036c7bda782 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -198,8 +198,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   # The z3 version isabelle uses is only built for x86_64
   # even though it can work on apple-silicon with rosetta, leave this up to the user
-  # TODO: revert me to be on all platforms but aarch64-linux on Isabelle2026
-  # They managed to rebuild z3 for aarch64-darwin for Isabelle2026
   doCheck = stdenv.hostPlatform.isx86_64;
   checkPhase = "bin/isabelle build -v HOL-SMT_Examples";
 
