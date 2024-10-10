From: "Bouke van der Bijl" <i@bou.ke>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openmvg: only build with openmp when stdenv isClang
Date: Thu, 10 Oct 2024 12:53:26 +0000
Message-ID: <347729.patch.68303b1f440b@nixpkgs.nixlore.dev>
In-Reply-To: <347729@nixpkgs.nixlore.dev>
References: <347729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347729/commits/68303b1f440b6c9d5fea04b943239df59ff3c87b
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise you end up with both libgomp and libomp linked into the binary
---
 pkgs/applications/science/misc/openmvg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/misc/openmvg/default.nix b/pkgs/applications/science/misc/openmvg/default.nix
index a535f436ddb1..e63a5ea8cca4 100644
--- a/pkgs/applications/science/misc/openmvg/default.nix
+++ b/pkgs/applications/science/misc/openmvg/default.nix
@@ -42,10 +42,10 @@ stdenv.mkDerivation rec {
     libjpeg
     libpng
     libtiff
-    openmp
     osi
     zlib
-  ];
+  ]
+  ++ lib.optional stdenv.cc.isClang openmp;
 
   nativeBuildInputs = [ cmake pkg-config ];
 
