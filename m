From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] profile-cleaner: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:07:35 +0000
Message-ID: <601251.patch.03a04089bba5@nixpkgs.nixlore.dev>
In-Reply-To: <601251@nixpkgs.nixlore.dev>
References: <601251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601251/commits/03a04089bba5d5c3b01ff22e1caf726c71e8bac4
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/profile-cleaner/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/pr/profile-cleaner/package.nix b/pkgs/by-name/pr/profile-cleaner/package.nix
index 1d9f77898739..2467c0819608 100644
--- a/pkgs/by-name/pr/profile-cleaner/package.nix
+++ b/pkgs/by-name/pr/profile-cleaner/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   makeWrapper,
   parallel,
   sqlite,
@@ -20,7 +21,12 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-gY6fmm6B6H7tg3xENnqaoy1QEMIf+a3k/C+JcnkyZwo=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ];
+  # Shebang of profile-cleaner
+  buildInputs = [ bashNonInteractive ];
 
   installPhase = ''
     PREFIX=\"\" DESTDIR=$out make install
