From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] deno: remove unnecessary x86_64-darwin workarounds
Date: Wed, 25 Dec 2024 11:36:59 +0000
Message-ID: <368102.patch.b6ff90942635@nixpkgs.nixlore.dev>
In-Reply-To: <368102@nixpkgs.nixlore.dev>
References: <368102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368102/commits/b6ff909426351687246fea22e2f80bee0fdba7fd
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deno/package.nix | 11 +----------
 1 file changed, 1 insertion(+), 10 deletions(-)

diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
index 31dcff0f7e77..100de753161a 100644
--- a/pkgs/by-name/de/deno/package.nix
+++ b/pkgs/by-name/de/deno/package.nix
@@ -7,8 +7,6 @@
   cmake,
   protobuf,
   installShellFiles,
-  apple-sdk_11,
-  darwinMinVersionHook,
   librusty_v8 ? callPackage ./librusty_v8.nix {
     inherit (callPackage ./fetchers.nix { }) fetchLibrustyV8;
   },
@@ -55,14 +53,7 @@ rustPlatform.buildRustPackage rec {
     "--disable-multi-os-directory"
   ];
 
-  buildInputs =
-    [ libffi ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      apple-sdk_11
-      # V8 supports 10.15+; binary references `aligned_alloc` directly
-      (darwinMinVersionHook "10.15")
-    ];
-
+  buildInputs = [ libffi ];
   buildAndTestSubdir = "cli";
 
   # work around "error: unknown warning group '-Wunused-but-set-parameter'"
