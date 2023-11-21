From: "eth3lbert" <eth3lbert+dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ast-grep: fix build with clang 12+
Date: Tue, 21 Nov 2023 07:45:59 +0000
Message-ID: <268894.patch.8bba01f0347f@nixpkgs.nixlore.dev>
In-Reply-To: <268894@nixpkgs.nixlore.dev>
References: <268894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268894/commits/8bba01f0347f662dcf4f15d82bed86ea26c0ac4f
X-GitHub-Login: eth3lbert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Work around NixOS#166205
---
 pkgs/by-name/as/ast-grep/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/as/ast-grep/package.nix b/pkgs/by-name/as/ast-grep/package.nix
index b1979b00b081..226174fd85c4 100644
--- a/pkgs/by-name/as/ast-grep/package.nix
+++ b/pkgs/by-name/as/ast-grep/package.nix
@@ -17,6 +17,11 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-OFNqBkPAKaSqDQUWisupj6FlDbm3kw0xq5nbvj04H5U=";
 
+  # Work around https://github.com/NixOS/nixpkgs/issues/166205.
+  env = lib.optionalAttrs stdenv.cc.isClang {
+    NIX_LDFLAGS = "-l${stdenv.cc.libcxx.cxxabi.libName}";
+  };
+
   # error: linker `aarch64-linux-gnu-gcc` not found
   postPatch = ''
     rm .cargo/config.toml
