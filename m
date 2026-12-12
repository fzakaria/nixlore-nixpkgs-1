From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] script-directory: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 12:26:37 +0000
Message-ID: <601313.patch.81e3d8115f61@nixpkgs.nixlore.dev>
In-Reply-To: <601313@nixpkgs.nixlore.dev>
References: <601313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601313/commits/81e3d8115f61896bc1e62e2343511d2fe455e73b
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/script-directory/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sc/script-directory/package.nix b/pkgs/by-name/sc/script-directory/package.nix
index a57e15a442cf..36100678ae43 100644
--- a/pkgs/by-name/sc/script-directory/package.nix
+++ b/pkgs/by-name/sc/script-directory/package.nix
@@ -2,9 +2,11 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
+  bashNonInteractive,
   installShellFiles,
   patsh,
   coreutils,
+  gnused,
 }:
 
 stdenvNoCC.mkDerivation rec {
@@ -18,13 +20,20 @@ stdenvNoCC.mkDerivation rec {
     hash = "sha256-X5RWCJQUqDnG2umcCk5KS6HQinTJVapBHp6szEmbc4U=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     installShellFiles
     patsh
   ];
 
   # needed for cross
-  buildInputs = [ coreutils ];
+  buildInputs = [
+    bashNonInteractive # Shebang of sd
+    coreutils
+    gnused
+  ];
 
   installPhase = ''
     runHook preInstall
