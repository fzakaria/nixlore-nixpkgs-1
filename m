From: "Magnus Holm" <judofyr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdbtools: fix build on latest Clang
Date: Thu, 23 Nov 2023 22:12:37 +0000
Message-ID: <269507.patch.51cb86354998@nixpkgs.nixlore.dev>
In-Reply-To: <269507@nixpkgs.nixlore.dev>
References: <269507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269507/commits/51cb863549988d947b555c98215b3a554fe06525
X-GitHub-Login: judofyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes NixOS/nixpkgs#269503

Co-authored-by: Emily Trau <13267947+emilytrau@users.noreply.github.com>
---
 pkgs/tools/misc/mdbtools/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/misc/mdbtools/default.nix b/pkgs/tools/misc/mdbtools/default.nix
index 95d8f9e3bb7b..327b58d8d78b 100644
--- a/pkgs/tools/misc/mdbtools/default.nix
+++ b/pkgs/tools/misc/mdbtools/default.nix
@@ -16,6 +16,8 @@ stdenv.mkDerivation rec {
 
   configureFlags = [ "--disable-scrollkeeper" ];
 
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=unused-but-set-variable";
+
   nativeBuildInputs = [
     pkg-config bison flex autoreconfHook txt2man which
   ];
