From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] misskey: 2024.11.0 -> 2025.6.3
Date: Mon, 07 Jul 2025 09:29:38 +0000
Message-ID: <423156.patch.bf2beb8ce9e0@nixpkgs.nixlore.dev>
In-Reply-To: <423156@nixpkgs.nixlore.dev>
References: <423156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423156/commits/bf2beb8ce9e0039d6412d6fb00b497e26c2cf94b
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/misskey/package.nix | 17 +++--------------
 1 file changed, 3 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/mi/misskey/package.nix b/pkgs/by-name/mi/misskey/package.nix
index 095be9b68dff..84a05592824e 100644
--- a/pkgs/by-name/mi/misskey/package.nix
+++ b/pkgs/by-name/mi/misskey/package.nix
@@ -3,7 +3,6 @@
   lib,
   nixosTests,
   fetchFromGitHub,
-  fetchpatch,
   nodejs,
   pnpm_9,
   makeWrapper,
@@ -18,26 +17,16 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "misskey";
-
-  version = "2024.11.0";
+  version = "2025.6.3";
 
   src = fetchFromGitHub {
     owner = "misskey-dev";
     repo = "misskey";
     tag = finalAttrs.version;
-    hash = "sha256-uei5Ojx39kCbS8DCjHZ5PoEAsqJ5vC6SsFqIEIJ16n8=";
+    hash = "sha256-6UZcIZlfcYcQgjR/jrNhsoLNQGml2tjK3LYLI0fdgMU=";
     fetchSubmodules = true;
   };
 
-  patches = [
-    (fetchpatch {
-      # https://github.com/misskey-dev/misskey/security/advisories/GHSA-w98m-j6hq-cwjm
-      name = "CVE-2025-24896.patch";
-      url = "https://github.com/misskey-dev/misskey/commit/ba9f295ef2bf31cc90fa587e20b9a7655b7a1824.patch";
-      hash = "sha256-jNl2AdLaG3v8QB5g/UPTupdyP1yGR0WcWull7EA7ogs=";
-    })
-  ];
-
   nativeBuildInputs = [
     nodejs
     pnpm_9.configHook
@@ -48,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
   # https://nixos.org/manual/nixpkgs/unstable/#javascript-pnpm
   pnpmDeps = pnpm_9.fetchDeps {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-YWZhm5eKjB6JGP45WC3UrIkr7vuBUI4Q3oiK8Lst3dI=";
+    hash = "sha256-T8LwpEjeWNmkIo3Dn1BCFHBsTzA/Dt6/pk/NMtvT0N4=";
   };
 
   buildPhase = ''
