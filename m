From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] passage: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:19:43 +0000
Message-ID: <601257.patch.eacaba6c828f@nixpkgs.nixlore.dev>
In-Reply-To: <601257@nixpkgs.nixlore.dev>
References: <601257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601257/commits/eacaba6c828f08a75c201f7c7ca6a5a4e3f7d1d3
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/passage/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/pa/passage/package.nix b/pkgs/by-name/pa/passage/package.nix
index 72f556375c96..754d849ed228 100644
--- a/pkgs/by-name/pa/passage/package.nix
+++ b/pkgs/by-name/pa/passage/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   makeBinaryWrapper,
+  bashNonInteractive,
   replaceVars,
   pass,
   passage,
@@ -58,8 +59,14 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'SYSTEM_EXTENSION_DIR=""' 'SYSTEM_EXTENSION_DIR="''${SYSTEM_EXTENSION_DIR:-${placeholder "out"}/lib/password-store/extensions}"'
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeBinaryWrapper ];
 
+  # Shebang of passage
+  buildInputs = [ bashNonInteractive ];
+
   extraPath = lib.makeBinPath (
     [
       age
