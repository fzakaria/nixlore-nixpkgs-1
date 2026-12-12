From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] visualvm: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 09:11:26 +0000
Message-ID: <601209.patch.f0949b597953@nixpkgs.nixlore.dev>
In-Reply-To: <601209@nixpkgs.nixlore.dev>
References: <601209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601209/commits/f0949b597953d6d597ccf0ac9a4990d8ef05403e
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/visualvm/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/vi/visualvm/package.nix b/pkgs/by-name/vi/visualvm/package.nix
index 9c6bf9cdcccb..272c9231e746 100644
--- a/pkgs/by-name/vi/visualvm/package.nix
+++ b/pkgs/by-name/vi/visualvm/package.nix
@@ -5,6 +5,7 @@
   makeWrapper,
   makeDesktopItem,
   copyDesktopItems,
+  bashNonInteractive,
   jdk,
 }:
 
@@ -30,11 +31,17 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     makeWrapper
     copyDesktopItems
   ];
 
+  # Shebangs of bin/visualvm and platform/lib/nbexec
+  buildInputs = [ bashNonInteractive ];
+
   installPhase = ''
     runHook preInstall
 
