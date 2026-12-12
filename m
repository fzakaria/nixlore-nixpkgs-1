From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] tmpmail: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 12:23:39 +0000
Message-ID: <601311.patch.451a2f603d41@nixpkgs.nixlore.dev>
In-Reply-To: <601311@nixpkgs.nixlore.dev>
References: <601311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601311/commits/451a2f603d41030cf14e59fadf6b4b9a8e14262f
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tm/tmpmail/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/tm/tmpmail/package.nix b/pkgs/by-name/tm/tmpmail/package.nix
index 2ad2af3f6cd6..c62d8523a8bc 100644
--- a/pkgs/by-name/tm/tmpmail/package.nix
+++ b/pkgs/by-name/tm/tmpmail/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  bashNonInteractive,
   stdenvNoCC,
   w3m,
   curl,
@@ -25,11 +26,17 @@ stdenvNoCC.mkDerivation rec {
 
   dontBuild = true;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     makeWrapper
     installShellFiles
   ];
 
+  # Shebang of tmpmail
+  buildInputs = [ bashNonInteractive ];
+
   installPhase = ''
     mkdir -p $out/bin
     install -Dm755 -t $out/bin tmpmail
