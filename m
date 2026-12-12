From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] rmate-sh: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:31:53 +0000
Message-ID: <601267.patch.833afbf3ea79@nixpkgs.nixlore.dev>
In-Reply-To: <601267@nixpkgs.nixlore.dev>
References: <601267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601267/commits/833afbf3ea79d4bd6ad1b0b12d9124bb8de65372
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rm/rmate-sh/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/rm/rmate-sh/package.nix b/pkgs/by-name/rm/rmate-sh/package.nix
index cfb137e8592d..902f92f26c5b 100644
--- a/pkgs/by-name/rm/rmate-sh/package.nix
+++ b/pkgs/by-name/rm/rmate-sh/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   patsh,
   hostname,
   coreutils,
@@ -18,10 +19,16 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-fmK6h9bqZ0zO3HWfZvPdYuZ6i/0HZ1CA3FUnkS+E9ns=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ patsh ];
 
   # needed for cross
-  buildInputs = [ coreutils ];
+  buildInputs = [
+    bashNonInteractive # Shebang of rmate
+    coreutils
+  ];
 
   buildPhase = ''
     runHook preBuild
