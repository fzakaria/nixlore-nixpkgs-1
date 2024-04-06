From: "7c6f434c" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/tools/analysis/radare2/default.nix
Date: Sat, 06 Apr 2024 14:05:32 +0000
Message-ID: <302111.patch.e2ae00c7d554@nixpkgs.nixlore.dev>
In-Reply-To: <302111@nixpkgs.nixlore.dev>
References: <302111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302111/commits/e2ae00c7d554a7fe33bbee366da5150db229444f
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Mario Rodas <marsam@users.noreply.github.com>
---
 pkgs/development/tools/analysis/radare2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/analysis/radare2/default.nix b/pkgs/development/tools/analysis/radare2/default.nix
index cf31badfb3fc..61ac7bbfe464 100644
--- a/pkgs/development/tools/analysis/radare2/default.nix
+++ b/pkgs/development/tools/analysis/radare2/default.nix
@@ -81,9 +81,9 @@ stdenv.mkDerivation rec {
 
   # TODO: remove when upstream fixes the issue
   # https://github.com/radareorg/radare2/issues/22793
-  NIX_CFLAGS_COMPILE = lib.optionals stdenv.isDarwin [
+  env.NIX_CFLAGS_COMPILE = toString (lib.optionals stdenv.isDarwin [
      "-DTHREAD_CONVERT_THREAD_STATE_TO_SELF=1"
-  ];
+  ]);
 
   enableParallelBuilding = true;
   depsBuildBuild = [ buildPackages.stdenv.cc ];
