From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] asn: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:07:32 +0000
Message-ID: <601251.patch.db5711e2661f@nixpkgs.nixlore.dev>
In-Reply-To: <601251@nixpkgs.nixlore.dev>
References: <601251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601251/commits/db5711e2661f848c8478dbe58976fa988030734d
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asn/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/as/asn/package.nix b/pkgs/by-name/as/asn/package.nix
index f9c2dc52f6f4..ea8b50fbd63b 100644
--- a/pkgs/by-name/as/asn/package.nix
+++ b/pkgs/by-name/as/asn/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   makeWrapper,
   curl,
   whois,
@@ -25,10 +26,17 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-d1DlPX1FZNBh1u55DN3S/7/8Q0RElJ6os5J9XlH+EOU=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     makeWrapper
   ];
 
+  buildInputs = [
+    bashNonInteractive # Shebang of asn
+  ];
+
   installPhase = ''
     install -Dv asn "$out/bin/asn"
 
