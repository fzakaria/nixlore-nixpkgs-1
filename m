From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] todo-txt-cli: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 12:26:40 +0000
Message-ID: <601313.patch.a3cf93e91c9f@nixpkgs.nixlore.dev>
In-Reply-To: <601313@nixpkgs.nixlore.dev>
References: <601313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601313/commits/a3cf93e91c9f51d016920af0a8d0f998cd10a198
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/todo-txt-cli/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/to/todo-txt-cli/package.nix b/pkgs/by-name/to/todo-txt-cli/package.nix
index 6f97d015d235..7858fe7e06b4 100644
--- a/pkgs/by-name/to/todo-txt-cli/package.nix
+++ b/pkgs/by-name/to/todo-txt-cli/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  bashNonInteractive,
 }:
 let
   version = "2.13.0";
@@ -15,6 +16,12 @@ stdenv.mkDerivation {
     sha256 = "sha256-07klQ0ApqsISITwQP7ZXOk+WDHTdRno++sm9mv6J0V8=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Shebang of bin/todo.sh
+  buildInputs = [ bashNonInteractive ];
+
   installPhase = ''
     install -vd $out/bin
     install -vm 755 todo.sh $out/bin
