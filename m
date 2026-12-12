From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] notemap: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:53:08 +0000
Message-ID: <601286.patch.82086d31296b@nixpkgs.nixlore.dev>
In-Reply-To: <601286@nixpkgs.nixlore.dev>
References: <601286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601286/commits/82086d31296b410a08daac8a6cb333b6f8a60b9d
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/notemap/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/no/notemap/package.nix b/pkgs/by-name/no/notemap/package.nix
index 8fb4432a30f8..7a06d143a32e 100644
--- a/pkgs/by-name/no/notemap/package.nix
+++ b/pkgs/by-name/no/notemap/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchzip,
+  bashNonInteractive,
   pkg-config,
   libressl,
 }:
@@ -15,11 +16,15 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "0s9c1xx0iggyzclqw3294bjv7qgvd5l5zgbryks4hvfibr73r6ps";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     pkg-config
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebang of git-notemap
     libressl
   ];
 
