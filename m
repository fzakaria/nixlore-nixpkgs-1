From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] icon-lang: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:40:57 +0000
Message-ID: <601271.patch.38bd2aaa6360@nixpkgs.nixlore.dev>
In-Reply-To: <601271@nixpkgs.nixlore.dev>
References: <601271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601271/commits/38bd2aaa6360a74b507d853e7928b4d24d8812f0
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/icon-lang/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ic/icon-lang/package.nix b/pkgs/by-name/ic/icon-lang/package.nix
index ea4338056889..fd3b09971e01 100644
--- a/pkgs/by-name/ic/icon-lang/package.nix
+++ b/pkgs/by-name/ic/icon-lang/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   libx11,
   libxpm,
   libxt,
@@ -18,7 +19,13 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-COXB03j5keTaRP/ggOU4065NFk3bmK5NTSet4CBGFSM=";
   };
 
-  buildInputs = lib.optionals withGraphics [
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  buildInputs = [
+    bashNonInteractive # Shebangs of the compiled Icon programs in bin
+  ]
+  ++ lib.optionals withGraphics [
     libx11
     libxpm
     libxt
