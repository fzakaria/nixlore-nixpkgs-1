From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cartridges: use webp for tiff compression
Date: Fri, 12 Jul 2024 07:39:04 +0000
Message-ID: <326497.patch.bfb87624b3d6@nixpkgs.nixlore.dev>
In-Reply-To: <326497@nixpkgs.nixlore.dev>
References: <326497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326497/commits/bfb87624b3d66198acb768700f812790eb3afe67
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is the default upstream and now works in nixpkgs after
67dea634b9ea2f82f29fad65abb7fb7f1c796b13
---
 pkgs/by-name/ca/cartridges/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/ca/cartridges/package.nix b/pkgs/by-name/ca/cartridges/package.nix
index eeb20dbfda77..0573d9a96588 100644
--- a/pkgs/by-name/ca/cartridges/package.nix
+++ b/pkgs/by-name/ca/cartridges/package.nix
@@ -25,9 +25,6 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-7T+q3T8z8SCpAn3ayodZeETOsTwL+hhVWzY2JyBEoi4=";
   };
 
-  # TODO: remove this when #286814 hits master
-  mesonFlags = [ "-Dtiff_compression=jpeg" ];
-
   nativeBuildInputs = [
     appstream
     blueprint-compiler
