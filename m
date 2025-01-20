From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wesnoth: pin to boost-1.86.0
Date: Mon, 20 Jan 2025 07:35:29 +0000
Message-ID: <375266.patch.d65302292e05@nixpkgs.nixlore.dev>
In-Reply-To: <375266@nixpkgs.nixlore.dev>
References: <375266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375266/commits/d65302292e05f00aa089980332ae6928041b3a9a
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change `wesnoth` fails the build on `master` as https://hydra.nixos.org/build/285762986:

    In file included from /build/source/src/server/common/server_base.cpp:16:
    /build/source/src/server/common/server_base.hpp:33:10: fatal error: boost/asio/io_service.hpp: No such file or directory
       33 | #include <boost/asio/io_service.hpp>
          |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~

Upstream fixed the build against boost-1.87.0, but only in development versions.
---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a21f709c36bf..d62e3d5f2910 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16697,6 +16697,7 @@ with pkgs;
   warsow = callPackage ../games/warsow { };
 
   wesnoth = callPackage ../games/wesnoth {
+    boost = boost186;
     inherit (darwin.apple_sdk.frameworks) Cocoa Foundation;
     # wesnoth requires lua built with c++, see https://github.com/wesnoth/wesnoth/pull/8234
     lua = lua5_4.override {
