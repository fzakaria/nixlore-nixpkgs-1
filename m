From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libbacktrace: add `--thread=1` workaround for `xz-5.6.0`
Date: Sat, 02 Mar 2024 17:07:35 +0000
Message-ID: <292828.patch.8f30d9e9f9fa@nixpkgs.nixlore.dev>
In-Reply-To: <292828@nixpkgs.nixlore.dev>
References: <292828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292828/commits/8f30d9e9f9fab875826cd665a9fa5c3923282c7c
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`xz-5.6.0` enabled threaded compression and decompression by default
which exposed testsuite failures. Let's flip thread back to single for
now.
---
 pkgs/development/libraries/libbacktrace/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/libbacktrace/default.nix b/pkgs/development/libraries/libbacktrace/default.nix
index 288185f92281..a4266b60e1f5 100644
--- a/pkgs/development/libraries/libbacktrace/default.nix
+++ b/pkgs/development/libraries/libbacktrace/default.nix
@@ -41,6 +41,10 @@ stdenv.mkDerivation {
     (lib.enableFeature enableShared "shared")
   ];
 
+  # Workaround upstream testsuite failure in multithreaded setup:
+  #   https://github.com/ianlancetaylor/libbacktrace/issues/118#issuecomment-1974850483
+  env.XZ_OPT = "--threads=1";
+
   doCheck = stdenv.isLinux && !stdenv.hostPlatform.isMusl;
 
   passthru = {
