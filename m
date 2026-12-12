From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] screenfetch: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 12:26:36 +0000
Message-ID: <601313.patch.3094db4df654@nixpkgs.nixlore.dev>
In-Reply-To: <601313@nixpkgs.nixlore.dev>
References: <601313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601313/commits/3094db4df65449d098f3a8935fc4610420da66c2
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/screenfetch/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/sc/screenfetch/package.nix b/pkgs/by-name/sc/screenfetch/package.nix
index 1fc0242ee5a0..b1906849055c 100644
--- a/pkgs/by-name/sc/screenfetch/package.nix
+++ b/pkgs/by-name/sc/screenfetch/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  bashNonInteractive,
   makeWrapper,
   coreutils,
   gawk,
@@ -57,7 +58,12 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-UNZMCLXhH4wDV0/fGWsB+KAi6aJVuPs6zpWXIQAqnjo=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ];
+  # Shebang of screenfetch
+  buildInputs = [ bashNonInteractive ];
 
   installPhase = ''
     runHook preInstall
