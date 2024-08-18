From: "CrepeGoat" <awqatty.b@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fix build on darwin platforms
Date: Sun, 18 Aug 2024 05:48:11 +0000
Message-ID: <335520.patch.1246ba8d8d1d@nixpkgs.nixlore.dev>
In-Reply-To: <335520@nixpkgs.nixlore.dev>
References: <335520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335520/commits/1246ba8d8d1d2f39e3f4363eec468190457492e3
X-GitHub-Login: CrepeGoat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when building on darwin, the build would fail when compiling
`spade-tests` with linker errors like the following:

```
error: linking with `/nix/store/gj5jfkr5y5s95vhgvh5hzq70p8dzhw57-clang-wrapper-16.0.6/bin/cc` failed: exit status: 1

...

  = note: Undefined symbols for architecture arm64:
            "_PyBaseObject_Type", referenced from:
                pyo3::pyclass::create_type_object::create_type_object::h32bb09bb3b93c8f8 (.llvm.6562022786284816598) in spade.spade.ed1a311ee7cc6dbd-cgu.2.rcgu.o
...
```

these missing symbols are all provided by the CPython object files. the
solution is thus to add the folder containing `libpython3.12.a` to the
linker's search paths via `-L` and the `lpython3.12` library to the
linking process via `-l`. these flags are passed to the linker via the
`NIX_CFLAGS_LINK` variable.
---
 pkgs/by-name/sp/spade/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sp/spade/package.nix b/pkgs/by-name/sp/spade/package.nix
index 2a3eb725e2d7..7994c45cbf74 100644
--- a/pkgs/by-name/sp/spade/package.nix
+++ b/pkgs/by-name/sp/spade/package.nix
@@ -5,6 +5,7 @@
 , nix-update
 , writeScript
 , git
+, python312
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -39,6 +40,8 @@ rustPlatform.buildRustPackage rec {
     '')
   ];
 
+  env.NIX_CFLAGS_LINK = lib.optionals stdenv.isDarwin "-L${python312}/lib/python3.12/config-3.12-darwin -lpython3.12";
+
   meta = with lib; {
     description = "Better hardware description language";
     homepage = "https://gitlab.com/spade-lang/spade";
@@ -47,6 +50,5 @@ rustPlatform.buildRustPackage rec {
     license = with licenses; [ eupl12 asl20 mit ];
     maintainers = with maintainers; [ pbsds ];
     mainProgram = "spade";
-    broken = stdenv.isDarwin; # ld: symbol(s) not found for architecture ${system}
   };
 }
