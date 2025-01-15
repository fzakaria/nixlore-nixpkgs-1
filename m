From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] astal.cava: unbreak
Date: Wed, 15 Jan 2025 22:27:10 +0000
Message-ID: <374156.patch.d2b502d03c03@nixpkgs.nixlore.dev>
In-Reply-To: <374156@nixpkgs.nixlore.dev>
References: <374156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374156/commits/d2b502d03c039376429d3afd5e77926197897d89
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required dependency `libcava` was merged to master, so this is no longer
broken.
---
 pkgs/development/libraries/astal/modules/cava.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/astal/modules/cava.nix b/pkgs/development/libraries/astal/modules/cava.nix
index f22ec48d033b..e4b55f6ad8f0 100644
--- a/pkgs/development/libraries/astal/modules/cava.nix
+++ b/pkgs/development/libraries/astal/modules/cava.nix
@@ -1,6 +1,13 @@
-{ buildAstalModule }:
+{
+  buildAstalModule,
+  libcava,
+  fftw,
+}:
 buildAstalModule {
   name = "cava";
+  buildInputs = [
+    libcava
+    fftw
+  ];
   meta.description = "Astal module for audio visualization using cava";
-  meta.broken = true; # https://github.com/NixOS/nixpkgs/pull/368312
 }
