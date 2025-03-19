From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] homepage-dashboard: use `tag` not `rev`; use `makeBinWrapper`
Date: Wed, 19 Mar 2025 09:44:44 +0000
Message-ID: <391235.patch.b3e43663761d@nixpkgs.nixlore.dev>
In-Reply-To: <391235@nixpkgs.nixlore.dev>
References: <391235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391235/commits/b3e43663761d128b032af6dcce87c7f845c40bec
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/homepage-dashboard/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ho/homepage-dashboard/package.nix b/pkgs/by-name/ho/homepage-dashboard/package.nix
index 86312d3f06e9..3189cbeacb15 100644
--- a/pkgs/by-name/ho/homepage-dashboard/package.nix
+++ b/pkgs/by-name/ho/homepage-dashboard/package.nix
@@ -1,7 +1,7 @@
 {
   fetchFromGitHub,
   nodePackages,
-  makeWrapper,
+  makeBinaryWrapper,
   nodejs,
   pnpm_10,
   python3,
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "gethomepage";
     repo = "homepage";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-7fi7cW+DKjU9CeVEg863UGwCqTXxA1UrwlK2vrx1c5w=";
   };
 
@@ -55,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [
-    makeWrapper
+    makeBinaryWrapper
     nodejs
     pnpm_10.configHook
   ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ cctools ];
