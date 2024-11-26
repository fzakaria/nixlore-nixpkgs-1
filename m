From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] diffstat: 1.66 -> 1.67
Date: Tue, 26 Nov 2024 06:35:08 +0000
Message-ID: <359198.patch.7b5a392c50a1@nixpkgs.nixlore.dev>
In-Reply-To: <359198@nixpkgs.nixlore.dev>
References: <359198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359198/commits/7b5a392c50a1ba698fd0a50db438a54eea06ffbb
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://invisible-island.net/diffstat/CHANGES.html#t20241111
---
 pkgs/by-name/di/diffstat/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/di/diffstat/package.nix b/pkgs/by-name/di/diffstat/package.nix
index 0e5b8d9a7174..a853c2b3d43c 100644
--- a/pkgs/by-name/di/diffstat/package.nix
+++ b/pkgs/by-name/di/diffstat/package.nix
@@ -1,17 +1,19 @@
-{ fetchurl, lib, stdenv }:
+{ fetchurl, lib, stdenv, zstd }:
 
 stdenv.mkDerivation rec {
   pname = "diffstat";
-  version = "1.66";
+  version = "1.67";
 
   src = fetchurl {
     urls = [
       "ftp://ftp.invisible-island.net/diffstat/diffstat-${version}.tgz"
       "https://invisible-mirror.net/archives/diffstat/diffstat-${version}.tgz"
     ];
-    sha256 = "sha256-9UUxu+Mujg+kYfAYtB469Ra2MggBcvNh8F5QNn7Ltp4=";
+    hash = "sha256-dg7QyZxtZDI41BuA5gJ4zxaD/7lKKDlUrH7xaMhSdmo=";
   };
 
+  buildInputs = [ zstd ];
+
   meta = with lib; {
     description = "Read output of diff and display a histogram of the changes";
     mainProgram = "diffstat";
