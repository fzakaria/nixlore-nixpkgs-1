From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.mdx: disable test for darwin sandbox
Date: Sat, 23 Nov 2024 01:27:39 +0000
Message-ID: <358285.patch.f4336eb013c3@nixpkgs.nixlore.dev>
In-Reply-To: <358285@nixpkgs.nixlore.dev>
References: <358285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358285/commits/f4336eb013c33438f347ba27759cd8c588aa63dc
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nice(0) returns EPERM in the darwin sandbox. Remove the call to
`Unix.nice` on darwin to just return 0
---
 pkgs/development/ocaml-modules/mdx/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/mdx/default.nix b/pkgs/development/ocaml-modules/mdx/default.nix
index d11c80644821..fec6773ded22 100644
--- a/pkgs/development/ocaml-modules/mdx/default.nix
+++ b/pkgs/development/ocaml-modules/mdx/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchurl, buildDunePackage, ocaml, findlib
+{ stdenv, lib, fetchurl, buildDunePackage, ocaml, findlib
 , alcotest
 , astring, cppo, fmt, logs, ocaml-version, camlp-streams, lwt, re, csexp
 , gitUpdater
@@ -15,6 +15,12 @@ buildDunePackage rec {
     hash = "sha256-GkDMkcxVPe0KIMmNQ0NUlTvbdZ7Mka02u7mn3QQSrxM=";
   };
 
+  # nice fails in darwin sandbox with EPERM
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace test/bin/mdx-test/expect/os_type/test-case.md \
+      --replace-fail Unix.nice ""
+  '';
+
   nativeBuildInputs = [ cppo ];
   propagatedBuildInputs = [
     astring fmt logs csexp ocaml-version camlp-streams re findlib
