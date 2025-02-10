From: "Hissssst" <37012324+hissssst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] crystal: add interpreter support
Date: Mon, 10 Feb 2025 09:09:40 +0000
Message-ID: <380842.patch.d9b92b685a30@nixpkgs.nixlore.dev>
In-Reply-To: <380842@nixpkgs.nixlore.dev>
References: <380842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380842/commits/d9b92b685a30960691ba7c7557a2522dc6349fbd
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/crystal/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
index dfe1b2a8de67..f22982027935 100644
--- a/pkgs/development/compilers/crystal/default.nix
+++ b/pkgs/development/compilers/crystal/default.nix
@@ -47,6 +47,7 @@ let
     gmp
     openssl
     readline
+    pcre2
     libxml2
     libyaml
     libffi
@@ -192,6 +193,7 @@ let
         zlib
         libxml2
         openssl
+        libffi
       ]
       ++ extraBuildInputs
       ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
@@ -199,6 +201,7 @@ let
       makeFlags = [
         "CRYSTAL_CONFIG_VERSION=${version}"
         "progress=1"
+        "interpreter=1"
       ];
 
       LLVM_CONFIG = "${llvmPackages.llvm.dev}/bin/llvm-config";
