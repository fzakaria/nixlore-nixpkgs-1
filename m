From: "Joost Nieuwenhuijse" <joost@newhouse.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perl: CompilerLexer: add -Wno-register
Date: Sat, 01 Mar 2025 12:52:06 +0000
Message-ID: <386081.patch.fff9885d23db@nixpkgs.nixlore.dev>
In-Reply-To: <386081@nixpkgs.nixlore.dev>
References: <386081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386081/commits/fff9885d23dbd83109ea93a765a96e1f2ab588ed
X-GitHub-Login: joostn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 429cde592b68..7aaf37988fe6 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -4115,6 +4115,10 @@ with self; {
     };
     nativeBuildInputs = [ pkgs.ld-is-cc-hook ];
     buildInputs = [ ModuleBuildXSUtil ];
+    #  src/compiler/util/Compiler_double_charactor_operator.cpp:9:54: error: ISO C++17 does not allow 'register' storage class specifier [-Wregister]
+    env = lib.optionalAttrs stdenv.cc.isClang {
+      NIX_CFLAGS_COMPILE = "-Wno-error=register";
+    };
     meta = {
       homepage = "https://github.com/goccy/p5-Compiler-Lexer";
       description = "Lexical Analyzer for Perl5";
