From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zenoh: 1.0.3 -> 1.1.0
Date: Wed, 11 Dec 2024 13:43:37 +0000
Message-ID: <364228.patch.1ef73f9eb642@nixpkgs.nixlore.dev>
In-Reply-To: <364228@nixpkgs.nixlore.dev>
References: <364228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364228/commits/1ef73f9eb642a80d1a40a6c26de535b480b2707b
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zenoh/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zenoh/package.nix b/pkgs/by-name/ze/zenoh/package.nix
index 63a8f7a25262..ae47bfbf2199 100644
--- a/pkgs/by-name/ze/zenoh/package.nix
+++ b/pkgs/by-name/ze/zenoh/package.nix
@@ -7,16 +7,16 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "zenoh";
-  version = "1.0.3";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "eclipse-zenoh";
     repo = "zenoh";
     rev = version;
-    hash = "sha256-3k266sIP3A76HlFGUax4XIVQqwCKSvShJuBIuNWKJ2c=";
+    hash = "sha256-Ydmd3eCXn+svMak1I5LU4rJNhzEEc2MiG5MoSMNOJ00=";
   };
 
-  cargoHash = "sha256-Ny7kLFJveibDmi48a5KS0GKumX4RUAkoeh66tx9oR5g=";
+  cargoHash = "sha256-AjMgnZ+GJPGMQsyeOQGyXpVrdw2zb7B9/KXWKlvKT1Q=";
 
   cargoBuildFlags = [
     "--workspace"
@@ -72,6 +72,12 @@ rustPlatform.buildRustPackage rec {
     # thread 'openclose_udp_only_connect_with_interface_restriction' panicked at io/zenoh-transport/tests/unicast_openclose.rs:802:63:
     # index out of bounds: the len is 0 but the index is 0
     "--skip openclose_udp_only_listen_with_interface_restriction"
+
+    # These tests require a network interface and fail in the sandbox
+    "--skip openclose_quic_only_listen_with_interface_restriction"
+    "--skip openclose_quic_only_connect_with_interface_restriction"
+    "--skip openclose_tls_only_connect_with_interface_restriction"
+    "--skip openclose_tls_only_listen_with_interface_restriction"
   ];
 
   passthru.tests.version = testers.testVersion {
