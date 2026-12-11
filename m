From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nlojet: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:23:52 +0000
Message-ID: <601010.patch.6bbabc2914b0@nixpkgs.nixlore.dev>
In-Reply-To: <601010@nixpkgs.nixlore.dev>
References: <601010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601010/commits/6bbabc2914b0206398b16cf611ba5055e7a6725a
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nl/nlojet/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/nl/nlojet/package.nix b/pkgs/by-name/nl/nlojet/package.nix
index 6b4dd3e43a41..abfb9d3ab115 100644
--- a/pkgs/by-name/nl/nlojet/package.nix
+++ b/pkgs/by-name/nl/nlojet/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitLab,
+  bashNonInteractive,
 }:
 
 stdenv.mkDerivation (finalAttrs: rec {
@@ -16,6 +17,12 @@ stdenv.mkDerivation (finalAttrs: rec {
     hash = "sha256-tVWjCX+O1ZtefxtyzKU7hfBodIeFDBRyqAcwLama9YE=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Shebang of bin/create-nlojet-user
+  buildInputs = [ bashNonInteractive ];
+
   env.CXXFLAGS = "-std=c++11";
 
   meta = {
