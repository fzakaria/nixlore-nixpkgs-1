From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitstatus: add `grep` to `nativeBuildInputs` for `darwin`
Date: Mon, 25 Nov 2024 16:15:10 +0000
Message-ID: <359036.patch.130589b1001e@nixpkgs.nixlore.dev>
In-Reply-To: <359036@nixpkgs.nixlore.dev>
References: <359036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359036/commits/130589b1001ee3e5ce7a0621ea6d7fcdf34598b6
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/NixOS/nixpkgs/issues/358116 we found out that
`drawin`'s `stdenv` lacks `grep` and breaks `libgit2` fork of
`gitstatus`. The change adds `gnugrep` as a workaround until `stdenv` is
fixed.
---
 pkgs/by-name/gi/gitstatus/romkatv_libgit2.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/gitstatus/romkatv_libgit2.nix b/pkgs/by-name/gi/gitstatus/romkatv_libgit2.nix
index 9881bd480406..f64e4322ac5c 100644
--- a/pkgs/by-name/gi/gitstatus/romkatv_libgit2.nix
+++ b/pkgs/by-name/gi/gitstatus/romkatv_libgit2.nix
@@ -1,4 +1,9 @@
-{ fetchFromGitHub, libgit2, ... }:
+{
+  fetchFromGitHub,
+  libgit2,
+  gnugrep,
+  ...
+}:
 
 libgit2.overrideAttrs (oldAttrs: {
   cmakeFlags = oldAttrs.cmakeFlags ++ [
@@ -26,4 +31,8 @@ libgit2.overrideAttrs (oldAttrs: {
   doCheck = false;
 
   patches = [ ];
+
+  # darwin stdenv lasks `grep`: https://github.com/NixOS/nixpkgs/issues/358116
+  # TODO: remove explicit inclusion when `grep` is back.
+  nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ gnugrep ];
 })
