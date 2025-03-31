From: "Alexander V. Nikolaev" <avn@avnik.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tla: unbreak build (build with gcc13Stdenv)
Date: Mon, 31 Mar 2025 17:38:53 +0000
Message-ID: <394965.patch.a9734a01b877@nixpkgs.nixlore.dev>
In-Reply-To: <394965@nixpkgs.nixlore.dev>
References: <394965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394965/commits/a9734a01b8771aa051bcedfe52640f601e30e99b
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is old unmaintained software, incompatible with GCC 14+

Signed-off-by: Alexander V. Nikolaev <avn@avnik.info>
---
 pkgs/by-name/tl/tla/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tl/tla/package.nix b/pkgs/by-name/tl/tla/package.nix
index d7d9185cd747..a6a8fa3b0f6a 100644
--- a/pkgs/by-name/tl/tla/package.nix
+++ b/pkgs/by-name/tl/tla/package.nix
@@ -1,5 +1,5 @@
 {
-  stdenv,
+  gcc13Stdenv,
   fetchurl,
   which,
   diffutils,
@@ -7,6 +7,10 @@
   gnutar,
 }:
 
+let
+  stdenv = gcc13Stdenv;
+in
+
 stdenv.mkDerivation rec {
   pname = "tla";
   version = "1.3.5";
