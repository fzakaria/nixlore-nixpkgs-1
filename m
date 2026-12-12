From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] imgurbash2: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 12:26:34 +0000
Message-ID: <601313.patch.0f16e6811443@nixpkgs.nixlore.dev>
In-Reply-To: <601313@nixpkgs.nixlore.dev>
References: <601313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601313/commits/0f16e6811443f772c7c326e583cace1663f9dff5
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imgurbash2/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/im/imgurbash2/package.nix b/pkgs/by-name/im/imgurbash2/package.nix
index 3631ba7200e9..9d6170551193 100644
--- a/pkgs/by-name/im/imgurbash2/package.nix
+++ b/pkgs/by-name/im/imgurbash2/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  bash,
+  bashNonInteractive,
   curl,
   xsel,
 }:
@@ -18,10 +18,13 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-7J3LquzcYX0wBR6kshz7VuPv/TftTzKFdWcgsML2DnI=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   installPhase = ''
     mkdir -p $out/bin
     cat <<EOF >$out/bin/imgurbash2
-    #!${bash}/bin/bash
+    #!${bashNonInteractive}/bin/bash
     PATH=${
       lib.makeBinPath [
         curl
