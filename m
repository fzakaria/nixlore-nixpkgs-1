From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kicad: remove unused pcre dependency
Date: Mon, 26 May 2025 15:04:06 +0000
Message-ID: <411136.patch.7d2de5d46344@nixpkgs.nixlore.dev>
In-Reply-To: <411136@nixpkgs.nixlore.dev>
References: <411136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411136/commits/7d2de5d46344df1e487bb27168265939ce4723a1
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pcre` is EOL and should not be used.
The `pcre` dependency defined for kicad was unused and can just be removed.
This can be verified by comparing builds with and without `pcre` using `diffoscope`.
Apart from nix store hashes, nothing changed.
---
 pkgs/applications/science/electronics/kicad/base.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
index 9bbf2c3f19c6..0c543022d270 100644
--- a/pkgs/applications/science/electronics/kicad/base.nix
+++ b/pkgs/applications/science/electronics/kicad/base.nix
@@ -18,7 +18,6 @@
   pkg-config,
   doxygen,
   graphviz,
-  pcre,
   libpthreadstubs,
   libXdmcp,
   unixODBC,
@@ -171,7 +170,6 @@ stdenv.mkDerivation rec {
       libX11
       wxGTK
       gtk3
-      pcre
       libXdmcp
       gettext
       glew
