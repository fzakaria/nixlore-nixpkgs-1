From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] tinystatus: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:25:48 +0000
Message-ID: <601264.patch.dbd75f25c5d3@nixpkgs.nixlore.dev>
In-Reply-To: <601264@nixpkgs.nixlore.dev>
References: <601264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601264/commits/dbd75f25c5d36ebff3ef49272828f8eea3c80650
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tinystatus/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ti/tinystatus/package.nix b/pkgs/by-name/ti/tinystatus/package.nix
index 59569bbd3faa..162829f0add9 100644
--- a/pkgs/by-name/ti/tinystatus/package.nix
+++ b/pkgs/by-name/ti/tinystatus/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
+  bashNonInteractive,
   makeBinaryWrapper,
   coreutils,
   curl,
@@ -25,8 +26,13 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-nPrABKKIDP1n1rhcojFJJ15kqa5b4s7F/wMAgD/eVBw=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeBinaryWrapper ];
 
+  buildInputs = [ bashNonInteractive ]; # Shebang of tinystatus
+
   installPhase = ''
     runHook preInstall
 
