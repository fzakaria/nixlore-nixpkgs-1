From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesa: fix for darwin
Date: Thu, 22 Feb 2024 01:14:03 +0000
Message-ID: <290525.patch.190cc2671764@nixpkgs.nixlore.dev>
In-Reply-To: <290525@nixpkgs.nixlore.dev>
References: <290525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290525/commits/190cc26717646b747a68a4cb9c5dc11a1321852c
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mesa/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index dff2f0021d46..8a8391faf435 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -141,6 +141,13 @@ self = stdenv.mkDerivation {
 
   patches = [
     ./opencl.patch
+  ] ++ lib.optionals (stdenv.system == "x86_64-darwin") [
+    # can't use the current version of memstreamHook, so let's disable open_memstream
+    (fetchpatch {
+      url = "https://gitlab.freedesktop.org/mesa/mesa/-/commit/c0dd2eabaaca939883a6c9b73ea7bfc476907e36.diff";
+      hash = "sha256-9M2+sqdO+F8tYDBCR14jehPn9lrZL3vGXDkcfWiyFT0=";
+      revert = true;
+    })
   ];
 
   postPatch = ''
