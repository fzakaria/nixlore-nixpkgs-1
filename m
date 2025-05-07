From: "langsjo" <roylangsjo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rmw: disable asan and ubsan from subproject
Date: Wed, 07 May 2025 13:41:15 +0000
Message-ID: <404929.patch.b62454fc80a4@nixpkgs.nixlore.dev>
In-Reply-To: <404929@nixpkgs.nixlore.dev>
References: <404929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404929/commits/b62454fc80a4c7956440fbb259ab7eaa9da85896
X-GitHub-Login: langsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The subproject "canfigger" has asan and ubsan enabled by default, this
commit adds a flag for meson to disable them
---
 pkgs/by-name/rm/rmw/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/rm/rmw/package.nix b/pkgs/by-name/rm/rmw/package.nix
index f405ef621d92..67834a1d65f6 100644
--- a/pkgs/by-name/rm/rmw/package.nix
+++ b/pkgs/by-name/rm/rmw/package.nix
@@ -30,6 +30,11 @@ stdenv.mkDerivation rec {
     ncurses
   ];
 
+  # The subproject "canfigger" has asan and ubsan enabled by default, disable it here
+  mesonFlags = [
+    "-Dcanfigger:b_sanitize=none"
+  ];
+
   meta = with lib; {
     description = "Trashcan/ recycle bin utility for the command line";
     homepage = "https://github.com/theimpossibleastronaut/rmw";
