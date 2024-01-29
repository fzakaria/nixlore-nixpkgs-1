From: "Tom Dohrmann" <erbse.13@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] emscriptenPackages.zlib: set --static
Date: Mon, 29 Jan 2024 16:07:23 +0000
Message-ID: <284792.patch.74600eba73d8@nixpkgs.nixlore.dev>
In-Reply-To: <284792@nixpkgs.nixlore.dev>
References: <284792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284792/commits/74600eba73d8ffeefc7eb3bdffdd48337cb7b121
X-GitHub-Login: Freax13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this flag is not set zlib defaults to building a shared library. We
want a static library.
`configurePhase` was copied from
pkgs/development/em-modules/generic/default.nix
and `--static` was added.
---
 pkgs/top-level/emscripten-packages.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/top-level/emscripten-packages.nix b/pkgs/top-level/emscripten-packages.nix
index f4d2fd06a90c..f11d6457492c 100644
--- a/pkgs/top-level/emscripten-packages.nix
+++ b/pkgs/top-level/emscripten-packages.nix
@@ -148,6 +148,12 @@ rec {
       env = (old.env or { }) // { NIX_CFLAGS_COMPILE = ""; };
       dontStrip = true;
       outputs = [ "out" ];
+      configurePhase = ''
+        HOME=$TMPDIR
+        mkdir -p .emscriptencache
+        export EM_CACHE=$(pwd)/.emscriptencache
+        emconfigure ./configure --prefix=$out --static
+      '';
       buildPhase = ''
         emmake make
       '';
