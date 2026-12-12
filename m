From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] bpm-tools: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 00:19:01 +0000
Message-ID: <601097.patch.3fcbdf3449bf@nixpkgs.nixlore.dev>
In-Reply-To: <601097@nixpkgs.nixlore.dev>
References: <601097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601097/commits/3fcbdf3449bf2580df2b99f91fcf552b44380cea
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bp/bpm-tools/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/bp/bpm-tools/package.nix b/pkgs/by-name/bp/bpm-tools/package.nix
index eb3cc603ac42..7911f6bda5d6 100644
--- a/pkgs/by-name/bp/bpm-tools/package.nix
+++ b/pkgs/by-name/bp/bpm-tools/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchurl,
+  bashNonInteractive,
   gnuplot,
   sox,
   flac,
@@ -28,10 +29,17 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "151vfbs8h3cibs7kbdps5pqrsxhpjv16y2iyfqbxzsclylgfivrp";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     makeWrapper
   ];
 
+  buildInputs = [
+    bashNonInteractive # Shebangs of bpm-graph and bpm-tag
+  ];
+
   installFlags = [
     "PREFIX=${placeholder "out"}"
   ];
