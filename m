From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] transcrypt: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:16:45 +0000
Message-ID: <601255.patch.879dc4a69bcc@nixpkgs.nixlore.dev>
In-Reply-To: <601255@nixpkgs.nixlore.dev>
References: <601255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601255/commits/879dc4a69bcc533cfb8949d5b0197923201516c1
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/transcrypt/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/tr/transcrypt/package.nix b/pkgs/by-name/tr/transcrypt/package.nix
index e39ddad04374..37e76d3a3293 100644
--- a/pkgs/by-name/tr/transcrypt/package.nix
+++ b/pkgs/by-name/tr/transcrypt/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   git,
   makeWrapper,
   openssl,
@@ -25,8 +26,11 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-OWLkgvhnQ9BqN+OTXnvAI3BWsO4RdzmJeWDYyFhfcJs=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
   nativeBuildInputs = [ makeWrapper ];
   buildInputs = [
+    bashNonInteractive # Shebang of transcrypt
     git
     openssl
     coreutils
