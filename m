From: "Keegan Carruthers-Smith" <keegan.csmith@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] src-cli: remove xorg.libX11 from buildInputs
Date: Wed, 18 Jun 2025 10:40:30 +0000
Message-ID: <417799.patch.9664103c0696@nixpkgs.nixlore.dev>
In-Reply-To: <417799@nixpkgs.nixlore.dev>
References: <417799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417799/commits/9664103c069690fc844831a66657e381d6d4cfed
X-GitHub-Login: keegancsmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure why this is here, I don't remember src-cli ever having this
dependency.
---
 pkgs/by-name/sr/src-cli/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/sr/src-cli/package.nix b/pkgs/by-name/sr/src-cli/package.nix
index f7df125984b8..0f84a15a6ea3 100644
--- a/pkgs/by-name/sr/src-cli/package.nix
+++ b/pkgs/by-name/sr/src-cli/package.nix
@@ -25,10 +25,6 @@ buildGoModule rec {
     "cmd/src"
   ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
-    xorg.libX11
-  ];
-
   ldflags = [
     "-s"
     "-w"
