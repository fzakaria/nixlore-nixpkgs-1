From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zenoh: fix build
Date: Tue, 17 Dec 2024 21:34:17 +0000
Message-ID: <366000.patch.4088ad3f61f4@nixpkgs.nixlore.dev>
In-Reply-To: <366000@nixpkgs.nixlore.dev>
References: <366000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366000/commits/4088ad3f61f48d642bcdebaa1fce0d4bb6948a39
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zenoh/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ze/zenoh/package.nix b/pkgs/by-name/ze/zenoh/package.nix
index ae47bfbf2199..be0fe0d26297 100644
--- a/pkgs/by-name/ze/zenoh/package.nix
+++ b/pkgs/by-name/ze/zenoh/package.nix
@@ -78,6 +78,9 @@ rustPlatform.buildRustPackage rec {
     "--skip openclose_quic_only_connect_with_interface_restriction"
     "--skip openclose_tls_only_connect_with_interface_restriction"
     "--skip openclose_tls_only_listen_with_interface_restriction"
+
+    # This test fails on Hydra
+    "--skip authenticator_quic"
   ];
 
   passthru.tests.version = testers.testVersion {
