From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesa: set -Dintel-xe-kmd=enabled
Date: Wed, 20 Mar 2024 02:53:19 +0000
Message-ID: <297343.patch.11bb3db48f33@nixpkgs.nixlore.dev>
In-Reply-To: <297343@nixpkgs.nixlore.dev>
References: <297343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297343/commits/11bb3db48f33065918aa44aa65d760cbfd2c281c
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Requested in https://github.com/NixOS/nixpkgs/issues/294788
---
 pkgs/development/libraries/mesa/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index 7920b4405b2e..a628002d89b6 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -213,6 +213,11 @@ self = stdenv.mkDerivation {
   ] ++ lib.optionals stdenv.isLinux [
     "-Dglvnd=true"
 
+    # Enable Intel Xe KMD support.
+    # can be removed after it's made the default in 24.1
+    # https://gitlab.freedesktop.org/mesa/mesa/-/commit/31920cb60c3cf487bc29ebd1d8ad8b1825e09fab
+    "-Dintel-xe-kmd=enabled"
+
     # Enable RT for Intel hardware
     # https://gitlab.freedesktop.org/mesa/mesa/-/issues/9080
     (lib.mesonEnable "intel-clc" (stdenv.buildPlatform == stdenv.hostPlatform))
