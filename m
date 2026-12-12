From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] gitflow: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:16:39 +0000
Message-ID: <601255.patch.38256b588eba@nixpkgs.nixlore.dev>
In-Reply-To: <601255@nixpkgs.nixlore.dev>
References: <601255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601255/commits/38256b588eba7396b0e6d6a6f7e917325dcba5fa
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitflow/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/gi/gitflow/package.nix b/pkgs/by-name/gi/gitflow/package.nix
index b409a66c666a..20313423d0d4 100644
--- a/pkgs/by-name/gi/gitflow/package.nix
+++ b/pkgs/by-name/gi/gitflow/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   makeWrapper,
+  bashNonInteractive,
   getopt,
   git,
   coreutils,
@@ -19,8 +20,14 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-kHirHG/bfsU6tKyQ0khNSTyChhzHfzib+HyA3LOtBI8=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ];
 
+  # Shebang of git-flow
+  buildInputs = [ bashNonInteractive ];
+
   preBuild = ''
     makeFlagsArray+=(prefix="$out")
   '';
