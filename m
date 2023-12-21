From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libsass: add some key reverse-dependencies to passthru.tests
Date: Thu, 21 Dec 2023 19:08:04 +0000
Message-ID: <275878.patch.c36724626c34@nixpkgs.nixlore.dev>
In-Reply-To: <275878@nixpkgs.nixlore.dev>
References: <275878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275878/commits/c36724626c34802e84461297b0da031d323a5531
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 328542368f1a39b1725a4af0e1b348770ee23b5f)
---
 pkgs/development/libraries/libsass/default.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libsass/default.nix b/pkgs/development/libraries/libsass/default.nix
index 6c3a5b5cce3f..e8dc8d2f86c6 100644
--- a/pkgs/development/libraries/libsass/default.nix
+++ b/pkgs/development/libraries/libsass/default.nix
@@ -1,4 +1,14 @@
-{ lib, stdenv, fetchFromGitHub, autoreconfHook, fetchpatch }:
+{ lib
+, stdenv
+, fetchFromGitHub
+, fetchpatch
+, autoreconfHook
+
+# for passthru.tests
+, gtk3
+, gtk4
+, sassc
+}:
 
 stdenv.mkDerivation rec {
   pname = "libsass";
@@ -30,6 +40,10 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ autoreconfHook ];
 
+  passthru.tests = {
+    inherit gtk3 gtk4 sassc;
+  };
+
   meta = with lib; {
     description = "A C/C++ implementation of a Sass compiler";
     homepage = "https://github.com/sass/libsass";
