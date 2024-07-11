From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/39] pshs: modernize
Date: Thu, 11 Jul 2024 23:20:58 +0000
Message-ID: <326402.patch.5bc8c6988fd5@nixpkgs.nixlore.dev>
In-Reply-To: <326402@nixpkgs.nixlore.dev>
References: <326402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326402/commits/5bc8c6988fd5c532d60eb2e725386f55e3196155
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/pshs/package.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ps/pshs/package.nix b/pkgs/by-name/ps/pshs/package.nix
index 35a7cf78cfc9..72423cc00ca4 100644
--- a/pkgs/by-name/ps/pshs/package.nix
+++ b/pkgs/by-name/ps/pshs/package.nix
@@ -8,16 +8,17 @@
   file,
   qrencode,
   miniupnpc,
+  nix-update-script,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "pshs";
   version = "0.3.4";
 
   src = fetchFromGitHub {
     owner = "mgorny";
     repo = "pshs";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     sha256 = "1j8j4r0vsmp6226q6jdgf9bzhx3qk7vdliwaw7f8kcsrkndkg6p4";
   };
 
@@ -25,6 +26,7 @@ stdenv.mkDerivation rec {
     autoreconfHook
     pkg-config
   ];
+
   buildInputs = [
     libevent
     file
@@ -32,14 +34,21 @@ stdenv.mkDerivation rec {
     miniupnpc
   ];
 
+  strictDeps = true;
+
   # SSL requires libevent at 2.1 with ssl support
   configureFlags = [ "--disable-ssl" ];
 
+  __structuredAttrs = true;
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Pretty small HTTP server - a command-line tool to share files";
     mainProgram = "pshs";
     homepage = "https://github.com/mgorny/pshs";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
     license = lib.licenses.bsd3;
     platforms = lib.platforms.linux;
   };
-}
+})
