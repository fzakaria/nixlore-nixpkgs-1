From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] icewm: fetch patch to fix start menu entries without icons
Date: Sat, 01 Mar 2025 17:41:30 +0000
Message-ID: <386156.patch.576b47b2ad5d@nixpkgs.nixlore.dev>
In-Reply-To: <386156@nixpkgs.nixlore.dev>
References: <386156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386156/commits/576b47b2ad5d1f189a523f99fb922776adc843ba
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/385959
https://github.com/bbidulock/icewm/issues/794

Why is this patch fetched from the `bbidulock` repo and
not from the `ice-wm` repo which contains the release commit?
According to https://github.com/ice-wm/icewm/wiki ,
the `ice-wm` repo is only used for releases;
development happens in `bbidulock`.
Due to this, the commit that is to be fetched hasn't
reached `ice-wm` yet (at the time of this writing).
---
 pkgs/by-name/ic/icewm/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/ic/icewm/package.nix b/pkgs/by-name/ic/icewm/package.nix
index 88331aea4135..cb92d3e82861 100644
--- a/pkgs/by-name/ic/icewm/package.nix
+++ b/pkgs/by-name/ic/icewm/package.nix
@@ -37,6 +37,7 @@
   pcre2,
   perl,
   pkg-config,
+  fetchpatch,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -94,6 +95,17 @@ stdenv.mkDerivation (finalAttrs: {
     pcre2
   ];
 
+  patches = [
+    # https://github.com/NixOS/nixpkgs/issues/385959
+    # https://github.com/bbidulock/icewm/issues/794
+    # TODO: remove this patch when it is included in a release
+    (fetchpatch {
+      name = "fdomenu-icons-quoted";
+      url = "https://github.com/bbidulock/icewm/commit/74bb0a2989127a3ff87d2932ff547713bc710cfe.patch";
+      hash = "sha256-/rMSJYGAJs9cgNu5j4Mov/PfO7ocXQeNRq0vasfRcKA=";
+    })
+  ];
+
   cmakeFlags = [
     "-DPREFIX=$out"
     "-DCFGDIR=/etc/icewm"
