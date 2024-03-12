From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ttyd.tests: fix eval
Date: Tue, 12 Mar 2024 22:55:41 +0000
Message-ID: <295448.patch.b7310fdc9bc7@nixpkgs.nixlore.dev>
In-Reply-To: <295448@nixpkgs.nixlore.dev>
References: <295448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295448/commits/b7310fdc9bc791a59afc41294bed8b844edbc911
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change `ttyd.tests` eval fails as:

    $ nix build --no-link -f. ttyd.tests
    error: undefined variable 'nixosTests'
           at /home/slyfox/dev/git/nixpkgs-master/pkgs/servers/ttyd/default.nix:24:14:
               23|   passthru.tests = {
               24|     inherit (nixosTests) ttyd;
                 |              ^
---
 pkgs/servers/ttyd/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/ttyd/default.nix b/pkgs/servers/ttyd/default.nix
index 68731b6f717d..23b782c540db 100644
--- a/pkgs/servers/ttyd/default.nix
+++ b/pkgs/servers/ttyd/default.nix
@@ -1,6 +1,7 @@
 { lib, stdenv, fetchFromGitHub
 , pkg-config, cmake, xxd
 , openssl, libwebsockets, json_c, libuv, zlib
+, nixosTests
 }:
 
 with builtins;
