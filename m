From: "Christoph Hrdinka" <c.git@hrdinka.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] postgresql: add PYTHONPATH via wrapProgram
Date: Sat, 18 Jan 2025 13:47:52 +0000
Message-ID: <374807.patch.9ed87a1015ce@nixpkgs.nixlore.dev>
In-Reply-To: <374807@nixpkgs.nixlore.dev>
References: <374807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374807/commits/9ed87a1015ce340bf2439bf95afea4097a97c781
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently `PYTHONPATH` is not set when building PostgreSQL. This results
in Python modules not being available within `pl/python3u`.

This commit adds `PYTHONPATH` of the supplied `python3` via `wrapProgram`,
which is especially useful when supplying a custom Python env.

(cherry picked from commit b6773ad79eb3bc735e3a8d6c230240b327d1254c)
---
 pkgs/servers/sql/postgresql/generic.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
index 6e23c0684b89..02a0e6bf79d2 100644
--- a/pkgs/servers/sql/postgresql/generic.nix
+++ b/pkgs/servers/sql/postgresql/generic.nix
@@ -301,10 +301,14 @@ let
           remove-references-to -t ${llvmPackages.llvm.dev} "$out/lib/llvmjit${dlSuffix}"
         '';
 
-      postFixup = lib.optionalString stdenv'.hostPlatform.isGnu ''
-        # initdb needs access to "locale" command from glibc.
-        wrapProgram $out/bin/initdb --prefix PATH ":" ${glibc.bin}/bin
-      '';
+      postFixup =
+        lib.optionalString stdenv'.hostPlatform.isGnu ''
+          # initdb needs access to "locale" command from glibc.
+          wrapProgram $out/bin/initdb --prefix PATH ":" ${glibc.bin}/bin
+        ''
+        + lib.optionalString pythonSupport ''
+          wrapProgram "$out/bin/postgres" --set PYTHONPATH "${python3}/${python3.sitePackages}"
+        '';
 
       doCheck = !stdenv'.hostPlatform.isDarwin;
       # autodetection doesn't seem to able to find this, but it's there.
