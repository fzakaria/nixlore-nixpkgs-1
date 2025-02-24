From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maim: use C++17 for icu >= 76 compat
Date: Mon, 24 Feb 2025 20:19:27 +0000
Message-ID: <384853.patch.9d1375901cab@nixpkgs.nixlore.dev>
In-Reply-To: <384853@nixpkgs.nixlore.dev>
References: <384853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384853/commits/9d1375901cabcc160b75b446e8a4029f5024f516
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maim/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/ma/maim/package.nix b/pkgs/by-name/ma/maim/package.nix
index 5afa385cff78..431fc3d774d0 100644
--- a/pkgs/by-name/ma/maim/package.nix
+++ b/pkgs/by-name/ma/maim/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   pkg-config,
   zlib,
@@ -52,6 +53,15 @@ stdenv.mkDerivation rec {
     icu
   ];
 
+  patches = [
+    # Use C++17 as required by icu
+    (fetchpatch {
+      name = "maim-c++-17.patch";
+      url = "https://github.com/naelstrof/maim/commit/e7fe09b6734baeb59081b8805be542c92178cf0f.patch";
+      sha256 = "0z9zvrr8msfli88jmhxm5knysi385s48j2w7zpacc7qhf4c5zh8c";
+    })
+  ];
+
   doCheck = false;
 
   meta = with lib; {
