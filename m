From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] mlvwm: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 12:02:16 +0000
Message-ID: <601295.patch.2d1fb5eaddea@nixpkgs.nixlore.dev>
In-Reply-To: <601295@nixpkgs.nixlore.dev>
References: <601295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601295/commits/2d1fb5eaddead7e6b0718a96e9eda6e373837bfd
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ml/mlvwm/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ml/mlvwm/package.nix b/pkgs/by-name/ml/mlvwm/package.nix
index 9c6fd1a00fed..074d9d5a48bd 100644
--- a/pkgs/by-name/ml/mlvwm/package.nix
+++ b/pkgs/by-name/ml/mlvwm/package.nix
@@ -27,14 +27,18 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "void (*action)();" "void (*action)(char *);"
   '';
 
-  nativeBuildInputs = [ installShellFiles ];
+  strictDeps = true;
+  __structuredAttrs = true;
+  nativeBuildInputs = [
+    gccmakedep
+    imake
+    installShellFiles
+  ];
 
   buildInputs = [
-    gccmakedep
     libx11
     libxext
     libxpm
-    imake
   ];
 
   buildPhase = ''
