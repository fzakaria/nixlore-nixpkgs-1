From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] liberation-circuit: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:10:34 +0000
Message-ID: <601253.patch.d72b87e715f1@nixpkgs.nixlore.dev>
In-Reply-To: <601253@nixpkgs.nixlore.dev>
References: <601253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601253/commits/d72b87e715f11914ac56e8cc12413995e801d69b
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liberation-circuit/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/li/liberation-circuit/package.nix b/pkgs/by-name/li/liberation-circuit/package.nix
index 285cf2b2dd1c..f844d2903e9d 100644
--- a/pkgs/by-name/li/liberation-circuit/package.nix
+++ b/pkgs/by-name/li/liberation-circuit/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  bashNonInteractive,
   pkg-config,
   allegro5,
   libGL,
@@ -19,11 +20,15 @@ stdenv.mkDerivation {
     hash = "sha256-zIwjh4CBSmKz7pF7GM5af+VslWho5jHOLsulbW4C8TY=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     pkg-config
     wrapGAppsHook3
   ];
   buildInputs = [
+    bashNonInteractive # Shebang of launcher.sh
     allegro5
     libGL
   ];
