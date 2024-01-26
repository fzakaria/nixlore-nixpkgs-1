From: "Trent Small" <sixstring982@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.type_eq: Fix build failure due to source tarball change
Date: Fri, 26 Jan 2024 17:01:05 +0000
Message-ID: <284058.patch.7cce34bd9778@nixpkgs.nixlore.dev>
In-Reply-To: <284058@nixpkgs.nixlore.dev>
References: <284058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284058/commits/7cce34bd977887001f5fad55fb516fea83306673
X-GitHub-Login: Sixstring982
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

v0.0.1 of `type_eq` needed to be re-released, due to feedback from
`opam-repository`, which edited the `type_eq.opam` file. Due to this
change, the source tarball changed slightly, and its hash is now
different.

We need to update the hash in its `nixpkgs` definition.
---
 pkgs/development/ocaml-modules/type_eq/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/type_eq/default.nix b/pkgs/development/ocaml-modules/type_eq/default.nix
index 388d8ac431c2..a1426789e3db 100644
--- a/pkgs/development/ocaml-modules/type_eq/default.nix
+++ b/pkgs/development/ocaml-modules/type_eq/default.nix
@@ -12,7 +12,7 @@ buildDunePackage rec {
 
   src = fetchurl {
     url = "https://github.com/skolemlabs/type_eq/releases/download/${version}/${pname}-${version}.tbz";
-    hash = "sha256-eFVZJJfU6hfb8vKNXOZLZ1cHcsDdzFUerbh2RZBt0Zk=";
+    hash = "sha256-4u/HF92Hbf9Rcv+JTAMPhYZjoKZ1cS0mBMkzU/hxx38=";
   };
 
   checkInputs = [
