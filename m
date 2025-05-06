From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go_1_24: backport CL662496 to fix segfault at runtime
Date: Tue, 06 May 2025 14:20:31 +0000
Message-ID: <404652.patch.3595707ca45a@nixpkgs.nixlore.dev>
In-Reply-To: <404652@nixpkgs.nixlore.dev>
References: <404652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404652/commits/3595707ca45aee12998dea7f19dc3d3a3c671778
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch has been merged upstream and will be part of the next Go 1.24
release.

Fedora 42 did the same in https://src.fedoraproject.org/rpms/golang/c/782a5318128373eddf80085ee2898a4dd9eb5654?branch=rawhide

See https://go-review.googlesource.com/c/go/+/662496
and https://github.com/golang/go/issues/73141
and https://github.com/golang/go/issues/73144

Fixes https://github.com/NixOS/nixpkgs/issues/392815 (and possibly a lot
more that haven't been reported yet).
---
 pkgs/development/compilers/go/1.24.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/compilers/go/1.24.nix b/pkgs/development/compilers/go/1.24.nix
index 6991b06118b6..b749a755db7f 100644
--- a/pkgs/development/compilers/go/1.24.nix
+++ b/pkgs/development/compilers/go/1.24.nix
@@ -12,6 +12,7 @@
   testers,
   skopeo,
   buildGo124Module,
+  fetchpatch2,
 }:
 
 let
@@ -49,6 +50,18 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   patches = [
+    # Backport "runtime: cleanup M vgetrandom state before dropping P" (CL 662496)
+    # to fix segfault in Go 1.24.
+    # https://go-review.googlesource.com/c/go/+/662496
+    # https://github.com/golang/go/issues/73141
+    # https://github.com/golang/go/issues/73144
+    # https://github.com/NixOS/nixpkgs/issues/392815
+    (fetchpatch2 {
+      name = "backport-cleanup-M-vgetrandom-state-before-dropping-P.patch";
+      url = "https://go.googlesource.com/go/+/0ab64e2caad9c09f6db3de23898a2294b07b9fd3^!?format=TEXT";
+      decode = "base64 -d";
+      hash = "sha256-XS4VACiMLaYxq1i3Wy26x0ifD9HoYajg7v4/RX42dsA=";
+    })
     (replaceVars ./iana-etc-1.17.patch {
       iana = iana-etc;
     })
