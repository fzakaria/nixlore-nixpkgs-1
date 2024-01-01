From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] conky: remove upstreamed patch
Date: Mon, 01 Jan 2024 14:25:25 +0000
Message-ID: <278071.patch.ac80e19d8c1a@nixpkgs.nixlore.dev>
In-Reply-To: <278071@nixpkgs.nixlore.dev>
References: <278071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278071/commits/ac80e19d8c1a117d653173ebd87aff9b150639b5
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the CheckIncludeFile -> CheckIncludeFiles fix previously addressed by
our postPatch code was merged into conky here:
https://github.com/brndnmtthws/conky/commit/3a574ba88b8ee8dffe748bb7f6af9d240314f994
---
 pkgs/os-specific/linux/conky/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/conky/default.nix b/pkgs/os-specific/linux/conky/default.nix
index 2301ac986a18..32eef7f9e26a 100644
--- a/pkgs/os-specific/linux/conky/default.nix
+++ b/pkgs/os-specific/linux/conky/default.nix
@@ -77,10 +77,7 @@ stdenv.mkDerivation rec {
     hash = "sha256-L8YSbdk+qQl17L4IRajFD/AEWRXb2w7xH9sM9qPGrQo=";
   };
 
-  postPatch = ''
-    sed -i -e '/include.*CheckIncludeFile)/i include(CheckIncludeFiles)' \
-      cmake/ConkyPlatformChecks.cmake
-  '' + optionalString docsSupport ''
+  postPatch = optionalString docsSupport ''
     substituteInPlace cmake/Conky.cmake --replace "# set(RELEASE true)" "set(RELEASE true)"
 
     cp ${catch2}/include/catch2/catch.hpp tests/catch2/catch.hpp
