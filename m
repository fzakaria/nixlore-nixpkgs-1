From: "ghpzin" <ghpzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pies: 1.3 -> 1.8
Date: Sun, 30 Mar 2025 18:08:40 +0000
Message-ID: <394689.patch.45dd437758b2@nixpkgs.nixlore.dev>
In-Reply-To: <394689@nixpkgs.nixlore.dev>
References: <394689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394689/commits/45dd437758b26f20a9ebd5f54470fb5f5176dc1b
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- update to latest release, fixes `implicit-function-declaration` errors
with gcc14:
```
pp.c: In function 'pp_add_option':
pp.c:29:7: error: implicit declaration of function 'exit' []
   29 |       exit (EX_CONFIG);
      |       ^~~~
```
---
 pkgs/by-name/pi/pies/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pies/package.nix b/pkgs/by-name/pi/pies/package.nix
index 4d9e858669be..c1775a84dbba 100644
--- a/pkgs/by-name/pi/pies/package.nix
+++ b/pkgs/by-name/pi/pies/package.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation rec {
   pname = "pies";
-  version = "1.3";
+  version = "1.8";
 
   src = fetchurl {
     url = "mirror://gnu/pies/${pname}-${version}.tar.bz2";
-    sha256 = "12r7rjjyibjdj08dvwbp0iflfpzl4s0zhn6cr6zj3hwf9gbzgl1g";
+    hash = "sha256-ZSi00WmC6il4+aSohqFKrKjtp6xFXYE7IIRGVwFmHWw=";
   };
 
   buildInputs = [ libxcrypt ];
