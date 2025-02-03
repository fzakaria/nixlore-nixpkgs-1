From: "holagus" <agustin.catellani@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pmccabe: fix build with gcc 14
Date: Mon, 03 Feb 2025 01:18:30 +0000
Message-ID: <378989.patch.ad8abb6bf229@nixpkgs.nixlore.dev>
In-Reply-To: <378989@nixpkgs.nixlore.dev>
References: <378989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378989/commits/ad8abb6bf2293a7594571f753379df8abe48cfbb
X-GitHub-Login: holaguz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A change in GCC 14 turned implicit function declarations an error. See: https://gcc.gnu.org/gcc-14/porting_to.html#implicit-function-declaration
---
 pkgs/by-name/pm/pmccabe/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/pm/pmccabe/package.nix b/pkgs/by-name/pm/pmccabe/package.nix
index 9f3982397dae..1b861d42901d 100644
--- a/pkgs/by-name/pm/pmccabe/package.nix
+++ b/pkgs/by-name/pm/pmccabe/package.nix
@@ -17,6 +17,10 @@ stdenv.mkDerivation rec {
     ./getopt_on_darwin.patch
   ];
 
+  # GCC 14 made implicit function declarations an error. With this switch we turn them
+  # back into a warning.
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
+
   configurePhase = ''
     sed -i -r Makefile \
       -e 's,/usr/,/,g' \
@@ -50,3 +54,4 @@ stdenv.mkDerivation rec {
     platforms = platforms.unix;
   };
 }
+
