From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] sowing: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:50:07 +0000
Message-ID: <601282.patch.26a784b4cbd4@nixpkgs.nixlore.dev>
In-Reply-To: <601282@nixpkgs.nixlore.dev>
References: <601282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601282/commits/26a784b4cbd4b771ce04772fbd6efeb2839835b1
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sowing/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/so/sowing/package.nix b/pkgs/by-name/so/sowing/package.nix
index a81fc9fdc654..e9e5c3b45d12 100644
--- a/pkgs/by-name/so/sowing/package.nix
+++ b/pkgs/by-name/so/sowing/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromBitbucket,
+  bashNonInteractive,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -15,6 +16,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-ol0xNAnL7ULU1CiGCFZrV37IAV4z1bcWa0f+tuMhQC8=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Shebangs of bin/bib2html, bin/pstogif and bin/pstoxbm
+  buildInputs = [ bashNonInteractive ];
+
   meta = {
     description = "Tools for documenting and improving portability";
     homepage = "https://wgropp.cs.illinois.edu/projects/software/sowing/";
