From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] ntpd-rs: inherit nixos test
Date: Mon, 20 May 2024 07:40:11 +0000
Message-ID: <313068.patch.f059856d3456@nixpkgs.nixlore.dev>
In-Reply-To: <313068@nixpkgs.nixlore.dev>
References: <313068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313068/commits/f059856d3456a06d0d7824fe01e004f2f2f6dc6f
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/ntpd-rs/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/tools/networking/ntpd-rs/default.nix b/pkgs/tools/networking/ntpd-rs/default.nix
index 017550a917ec..9fb2a9b3f6a2 100644
--- a/pkgs/tools/networking/ntpd-rs/default.nix
+++ b/pkgs/tools/networking/ntpd-rs/default.nix
@@ -5,6 +5,7 @@
 , installShellFiles
 , pandoc
 , Security
+, nixosTests
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -50,6 +51,12 @@ rustPlatform.buildRustPackage rec {
 
   outputs = [ "out" "man" ];
 
+  passthru = {
+    tests = {
+      nixos = lib.optionalAttrs stdenv.isLinux nixosTests.ntpd-rs;
+    };
+  };
+
   meta = with lib; {
     description = "A full-featured implementation of the Network Time Protocol";
     homepage = "https://tweedegolf.nl/en/pendulum";
