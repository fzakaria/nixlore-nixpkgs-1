From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] knot-resolver: disable a problematic test
Date: Sun, 02 Feb 2025 15:51:12 +0000
Message-ID: <378859.patch.a97cbce71dac@nixpkgs.nixlore.dev>
In-Reply-To: <378859@nixpkgs.nixlore.dev>
References: <378859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378859/commits/a97cbce71dac32ea015e92c0b906b78eeb18bdda
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/287484678/nixlog/1/tail
(cherry picked from commit 688ae50a81ad139947838eca8bd243826f3465fb)
---
 pkgs/servers/dns/knot-resolver/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/servers/dns/knot-resolver/default.nix b/pkgs/servers/dns/knot-resolver/default.nix
index c5b58811e7e4..73895b016128 100644
--- a/pkgs/servers/dns/knot-resolver/default.nix
+++ b/pkgs/servers/dns/knot-resolver/default.nix
@@ -70,6 +70,13 @@ let # un-indented, over the whole file
             --replace "ffi.load(" "ffi.load('${lib.getLib knot-dns}/lib/' .. "
         done
       ''
+      # https://gitlab.nic.cz/knot/knot-resolver/-/issues/925
+      + ''
+        patch modules/http/meson.build <<EOF
+        @@ -22 +21,0 @@
+        -  ['http', files('http.test.lua')],
+        EOF
+      ''
       # some tests have issues with network sandboxing, apparently
       + optionalString doInstallCheck ''
         echo 'os.exit(77)' > daemon/lua/trust_anchors.test/bootstrap.test.lua
