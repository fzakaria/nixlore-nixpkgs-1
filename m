From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvimpager: enable strictDeps & cleanup inputs
Date: Tue, 18 Mar 2025 07:17:54 +0000
Message-ID: <390878.patch.ac79e70a1eb9@nixpkgs.nixlore.dev>
In-Reply-To: <390878@nixpkgs.nixlore.dev>
References: <390878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390878/commits/ac79e70a1eb9ca5f12961c385c6db7413b39acc2
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nv/nvimpager/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nv/nvimpager/package.nix b/pkgs/by-name/nv/nvimpager/package.nix
index 8c1e479c6021..9a4b8908b2d0 100644
--- a/pkgs/by-name/nv/nvimpager/package.nix
+++ b/pkgs/by-name/nv/nvimpager/package.nix
@@ -2,6 +2,7 @@
   fetchFromGitHub,
   lib,
   stdenv,
+  bash,
   ncurses,
   neovim,
   procps,
@@ -22,11 +23,12 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = [
-    ncurses # for tput
-    procps # for nvim_get_proc() which uses ps(1)
+    bash
   ];
   nativeBuildInputs = [ scdoc ];
 
+  strictDeps = true;
+
   makeFlags = [ "PREFIX=$(out)" ];
   buildFlags = [
     "nvimpager.configured"
@@ -40,8 +42,10 @@ stdenv.mkDerivation rec {
   doCheck = true;
   nativeCheckInputs = [
     lua51Packages.busted
-    util-linux
+    ncurses # for tput
     neovim
+    procps # for nvim_get_proc() which uses ps(1)
+    util-linux
   ];
   # filter out one test that fails in the sandbox of nix or with neovim v0.10
   # or on macOS
@@ -51,6 +55,10 @@ stdenv.mkDerivation rec {
     }')
   '';
 
+  postFixup = ''
+    patchShebangs --update --host $out/bin/nvimpager
+  '';
+
   meta = with lib; {
     description = "Use neovim as pager";
     longDescription = ''
