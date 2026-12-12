From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] with-shell: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 12:26:42 +0000
Message-ID: <601313.patch.942b78e978ca@nixpkgs.nixlore.dev>
In-Reply-To: <601313@nixpkgs.nixlore.dev>
References: <601313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601313/commits/942b78e978cacf5782d68c3f169cf0dabeb55c0d
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/with-shell/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/wi/with-shell/package.nix b/pkgs/by-name/wi/with-shell/package.nix
index d28ac3d15842..fc6f71b03a7c 100644
--- a/pkgs/by-name/wi/with-shell/package.nix
+++ b/pkgs/by-name/wi/with-shell/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   installShellFiles,
 }:
 
@@ -16,8 +17,14 @@ stdenv.mkDerivation {
     hash = "sha256-mKHsLHs9/I+NUdb1t9wZWkPxXcsBlVWSj8fgZckXFXk=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ installShellFiles ];
 
+  # Shebang of with
+  buildInputs = [ bashNonInteractive ];
+
   installPhase = ''
     runHook preInstall
     install -D with $out/bin/with
