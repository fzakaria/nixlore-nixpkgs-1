From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] orangefs: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:17:50 +0000
Message-ID: <601000.patch.b289bdeb542e@nixpkgs.nixlore.dev>
In-Reply-To: <601000@nixpkgs.nixlore.dev>
References: <601000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601000/commits/b289bdeb542e9de1c871edc4cb41eae6bd97ca3c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orangefs/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/or/orangefs/package.nix b/pkgs/by-name/or/orangefs/package.nix
index 5c027a59fd19..3a0621921eb4 100644
--- a/pkgs/by-name/or/orangefs/package.nix
+++ b/pkgs/by-name/or/orangefs/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   bison,
   flex,
   autoreconfHook,
@@ -23,6 +24,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-bWQFr/37dmGyz9wmzGhmBI44CgAhBLlbKGMXf25c7zY=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     bison
     flex
@@ -30,6 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     autoreconfHook
   ];
   buildInputs = [
+    bashNonInteractive # Shebangs of pvfs2-start-all, pvfs2-gen-keys.sh and other scripts
     openssl
     db
     attr
