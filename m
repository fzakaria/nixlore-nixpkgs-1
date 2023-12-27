From: "Alexander Lash" <167740+abl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jam: set std=c89
Date: Wed, 27 Dec 2023 03:01:02 +0000
Message-ID: <277024.patch.40a19c1d4745@nixpkgs.nixlore.dev>
In-Reply-To: <277024@nixpkgs.nixlore.dev>
References: <277024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277024/commits/40a19c1d4745b3882a113132bed40e65f9c30ccf
X-GitHub-Login: abl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jam relies on c89 conventions; this restores the ability to build on recent Darwin.
---
 pkgs/development/tools/build-managers/jam/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/tools/build-managers/jam/default.nix b/pkgs/development/tools/build-managers/jam/default.nix
index 2a40c5970984..bf06954df4de 100644
--- a/pkgs/development/tools/build-managers/jam/default.nix
+++ b/pkgs/development/tools/build-managers/jam/default.nix
@@ -7,6 +7,9 @@ let
     depsBuildBuild = [ buildPackages.stdenv.cc ];
     nativeBuildInputs = [ bison ];
 
+    # Jam uses c89 conventions
+    env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-std=c89";
+
     # Jambase expects ar to have flags.
     preConfigure = ''
       export AR="$AR rc"
