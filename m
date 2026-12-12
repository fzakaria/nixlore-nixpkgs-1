From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] ani-skip: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 12:26:32 +0000
Message-ID: <601313.patch.3d982f4ac2c5@nixpkgs.nixlore.dev>
In-Reply-To: <601313@nixpkgs.nixlore.dev>
References: <601313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601313/commits/3d982f4ac2c5bdce423251dfbaf0aa4991636efe
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ani-skip/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/an/ani-skip/package.nix b/pkgs/by-name/an/ani-skip/package.nix
index aee0d02e5436..5439e68a7050 100644
--- a/pkgs/by-name/an/ani-skip/package.nix
+++ b/pkgs/by-name/an/ani-skip/package.nix
@@ -1,6 +1,7 @@
 {
   stdenvNoCC,
   fetchFromGitHub,
+  bashNonInteractive,
   makeWrapper,
   gnugrep,
   gnused,
@@ -19,7 +20,13 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-8EXJIY/YqTe2H0JDX/feMISCnHl2zs1LnvBkEk7Sss0=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [
+    bashNonInteractive # Shebang of ani-skip
+  ];
   runtimeInputs = [
     gnugrep
     gnused
