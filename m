From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] cgterm: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:25:46 +0000
Message-ID: <601264.patch.5dcc778f5729@nixpkgs.nixlore.dev>
In-Reply-To: <601264@nixpkgs.nixlore.dev>
References: <601264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601264/commits/5dcc778f5729b598d36fc6aeb76462ab7c67a6e4
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cg/cgterm/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/cg/cgterm/package.nix b/pkgs/by-name/cg/cgterm/package.nix
index 4a27cd58c596..b311be1e4217 100644
--- a/pkgs/by-name/cg/cgterm/package.nix
+++ b/pkgs/by-name/cg/cgterm/package.nix
@@ -16,6 +16,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Gk7t9wnVCRWwnqcItS3j031VqJnBqk6rHw1SABtzqfE=";
   };
 
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail "sdl-config" "${lib.getExe' (lib.getDev SDL) "sdl-config"}"
+  '';
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = [
     SDL
   ];
