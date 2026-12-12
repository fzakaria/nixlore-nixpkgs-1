From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] wsl-open: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 00:22:09 +0000
Message-ID: <601098.patch.36012eaf5aa5@nixpkgs.nixlore.dev>
In-Reply-To: <601098@nixpkgs.nixlore.dev>
References: <601098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601098/commits/36012eaf5aa5cc06b7c5e32290e36fd708c0a6be
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ws/wsl-open/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ws/wsl-open/package.nix b/pkgs/by-name/ws/wsl-open/package.nix
index 12a5e4ead602..86f2b927404b 100644
--- a/pkgs/by-name/ws/wsl-open/package.nix
+++ b/pkgs/by-name/ws/wsl-open/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   installShellFiles,
 }:
 
@@ -16,8 +17,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-amqkDXdgIqGjRZMkltwco0UAI++G0RY/MxLXwtlxogE=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ installShellFiles ];
 
+  # Shebang of wsl-open
+  buildInputs = [ bashNonInteractive ];
+
   installPhase = ''
     install -m0755 -D wsl-open.sh $out/bin/wsl-open
     installManPage wsl-open.1
