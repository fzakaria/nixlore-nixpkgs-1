From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] sshoogr: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 09:11:25 +0000
Message-ID: <601209.patch.50154b3e127c@nixpkgs.nixlore.dev>
In-Reply-To: <601209@nixpkgs.nixlore.dev>
References: <601209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601209/commits/50154b3e127c174e69385fc511010747d52efff5
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/sshoogr/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ss/sshoogr/package.nix b/pkgs/by-name/ss/sshoogr/package.nix
index f53ebfd7e1a2..d826a6ea67ee 100644
--- a/pkgs/by-name/ss/sshoogr/package.nix
+++ b/pkgs/by-name/ss/sshoogr/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchzip,
+  bashNonInteractive,
   jdk,
   makeWrapper,
 }:
@@ -15,8 +16,14 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "134qlx90y82g1rfxhyn12z9r2imm1l3fz09hrrn3pgcdcq5jz2s1";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ];
 
+  # Shebang of the wrapped sshoogr
+  buildInputs = [ bashNonInteractive ];
+
   installPhase = ''
     rm bin/sshoogr.bat
     cp -r . $out
