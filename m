From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] wtwitch: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 12:26:43 +0000
Message-ID: <601313.patch.b39d05d77f2e@nixpkgs.nixlore.dev>
In-Reply-To: <601313@nixpkgs.nixlore.dev>
References: <601313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601313/commits/b39d05d77f2e9a11f319eaa689a07c6fcebe060a
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wt/wtwitch/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/wt/wtwitch/package.nix b/pkgs/by-name/wt/wtwitch/package.nix
index 5ed33e44d2b8..6798c6ce3dc5 100644
--- a/pkgs/by-name/wt/wtwitch/package.nix
+++ b/pkgs/by-name/wt/wtwitch/package.nix
@@ -1,5 +1,6 @@
 {
   bash,
+  bashNonInteractive,
   coreutils-prefixed,
   curl,
   fetchFromCodeberg,
@@ -46,12 +47,18 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postBuild
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     scdoc
     installShellFiles
     makeWrapper
   ];
 
+  # Shebang of the wrapped wtwitch
+  buildInputs = [ bashNonInteractive ];
+
   installPhase = ''
     runHook preInstall
 
