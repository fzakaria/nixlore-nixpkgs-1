From: "SharzyL" <me@sharzy.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] riscv-pk: 1.0.0 -> unstable-2024-10-09
Date: Mon, 14 Oct 2024 09:06:19 +0000
Message-ID: <348486.patch.4974d65d14e7@nixpkgs.nixlore.dev>
In-Reply-To: <348486@nixpkgs.nixlore.dev>
References: <348486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348486/commits/4974d65d14e74941dc57d2cc8aebc1a9ad956be7
X-GitHub-Login: SharzyL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/riscv-pk/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/misc/riscv-pk/default.nix b/pkgs/misc/riscv-pk/default.nix
index 66b7321c780d..83ce454935f2 100644
--- a/pkgs/misc/riscv-pk/default.nix
+++ b/pkgs/misc/riscv-pk/default.nix
@@ -1,14 +1,14 @@
 { lib, stdenv, fetchFromGitHub, autoreconfHook, payload ? null }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "riscv-pk";
-  version = "1.0.0";
+  version = "1.0.0-unstable-2024-10-09";
 
   src = fetchFromGitHub {
     owner = "riscv";
     repo = "riscv-pk";
-    rev = "v${version}";
-    sha256 = "1cc0rz4q3a1zw8756b8yysw8lb5g4xbjajh5lvqbjix41hbdx6xz";
+    rev = "abadfdc507d5a75b6272dc360e70a80a510c758a";
+    sha256 = "sha256-02qcj0TAs7g4CSorWWbUzouS6mNthUOSdeocibw5g2A=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
@@ -25,6 +25,8 @@ stdenv.mkDerivation rec {
 
   hardeningDisable = [ "all" ];
 
+  # pk by default installs things in $out/$target_prefix/{bin,include,lib},
+  # we want to remove the target prefix directory hierarchy
   postInstall = ''
     mv $out/* $out/.cleanup
     mv $out/.cleanup/* $out
