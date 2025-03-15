From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] liblsl: add `updateScript`
Date: Sat, 15 Mar 2025 01:58:17 +0000
Message-ID: <389995.patch.9f532ba34311@nixpkgs.nixlore.dev>
In-Reply-To: <389995@nixpkgs.nixlore.dev>
References: <389995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389995/commits/9f532ba34311fe5666dad976ce12c794bdf5ac8b
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Helps @r-ryantm keep this up-to-date, without relying on Repology.
---
 pkgs/by-name/li/liblsl/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/liblsl/package.nix b/pkgs/by-name/li/liblsl/package.nix
index 686f93fd7320..b923bb0b4c22 100644
--- a/pkgs/by-name/li/liblsl/package.nix
+++ b/pkgs/by-name/li/liblsl/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -15,6 +16,7 @@ stdenv.mkDerivation rec {
     rev = "v${version}";
     sha256 = "sha256-nmu7Kxk4U5sGO8Od9JR4id4V4mjeibj4AHjUYhpGPeo=";
   };
+  passthru.updateScript = nix-update-script { };
 
   nativeBuildInputs = [ cmake ];
 
