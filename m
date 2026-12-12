From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] mo: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 09:08:22 +0000
Message-ID: <601206.patch.130740bdf1a1@nixpkgs.nixlore.dev>
In-Reply-To: <601206@nixpkgs.nixlore.dev>
References: <601206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601206/commits/130740bdf1a1c82bb7ce029aff08c2e2a015afb3
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mo/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/mo/mo/package.nix b/pkgs/by-name/mo/mo/package.nix
index f8abc2bebb5c..535606a717b5 100644
--- a/pkgs/by-name/mo/mo/package.nix
+++ b/pkgs/by-name/mo/mo/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  bashNonInteractive,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -15,6 +16,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-CFAvTpziKzSkdomvCf8PPXYbYcJxjB4EValz2RdD2b0=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Shebang of bin/mo
+  buildInputs = [ bashNonInteractive ];
+
   dontConfigure = true;
   dontBuild = true;
 
