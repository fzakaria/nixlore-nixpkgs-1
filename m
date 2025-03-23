From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] cairo: pull upstream fix for "out of memory" errors
Date: Sun, 23 Mar 2025 17:58:58 +0000
Message-ID: <392466.patch.16aed6eafd72@nixpkgs.nixlore.dev>
In-Reply-To: <392466@nixpkgs.nixlore.dev>
References: <392466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392466/commits/16aed6eafd72e747e64f59af27ddc2ffb7494fb7
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(backport of 6b576a6964f7bd4aa84ce508be1ad8cc3d90007c)
---
 pkgs/by-name/ca/cairo/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/ca/cairo/package.nix b/pkgs/by-name/ca/cairo/package.nix
index a76132ed8e3a..f77641fc2d56 100644
--- a/pkgs/by-name/ca/cairo/package.nix
+++ b/pkgs/by-name/ca/cairo/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch,
   gtk-doc,
   meson,
   ninja,
@@ -43,6 +44,16 @@ stdenv.mkDerivation (
       hash = "sha256-piubtCQl6ETMPW3d4EP/Odur7dFULrpXout5+FiJ1Fo=";
     };
 
+    patches = [
+      # Pull upstream fix to fix "out of memory" errors:
+      #   https://gitlab.freedesktop.org/cairo/cairo/-/merge_requests/595
+      (fetchpatch {
+        name = "fix-oom.patch";
+        url = "https://gitlab.freedesktop.org/cairo/cairo/-/commit/b9eed915f9a67380e7ef9d8746656455c43f67e2.patch";
+        hash = "sha256-iWYxMVeNpseClSTf7BfU9GBe+tJWc+DUJWTWE5MnGh4=";
+      })
+    ];
+
     outputs = [
       "out"
       "dev"
