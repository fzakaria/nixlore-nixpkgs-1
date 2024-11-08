From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/40] journaldriver: replace vendored with system libcurl
Date: Fri, 08 Nov 2024 05:11:33 +0000
Message-ID: <354399.patch.3f939a650ef6@nixpkgs.nixlore.dev>
In-Reply-To: <354399@nixpkgs.nixlore.dev>
References: <354399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354399/commits/3f939a650ef6fbb6fcb8f0edee406253e12d4102
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/journaldriver/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/jo/journaldriver/package.nix b/pkgs/by-name/jo/journaldriver/package.nix
index 89806e5443a9..ebf444928933 100644
--- a/pkgs/by-name/jo/journaldriver/package.nix
+++ b/pkgs/by-name/jo/journaldriver/package.nix
@@ -1,6 +1,6 @@
-{ lib, fetchgit, rustPlatform, pkg-config, openssl, systemd }:
+{ lib, fetchgit, rustPlatform, pkg-config, curl, openssl, systemd }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "journaldriver";
   version = "5656.0.0";
   cargoHash = "sha256-uNzgH9UM2DuC+dBn5N9tC1/AosUP6C+RkGLOh6c+u0s=";
@@ -14,7 +14,7 @@ rustPlatform.buildRustPackage rec {
     rev = "4e191353228197ce548d63cb9955e53661244f9c";
   };
 
-  buildInputs = [ openssl systemd ];
+  buildInputs = [ curl openssl systemd ];
   nativeBuildInputs = [ pkg-config ];
 
   meta = with lib; {
