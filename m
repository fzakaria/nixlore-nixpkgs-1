From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libgpiod: Switch over to fetchgit
Date: Fri, 21 Feb 2025 01:35:09 +0000
Message-ID: <383809.patch.52c68a56ab9a@nixpkgs.nixlore.dev>
In-Reply-To: <383809@nixpkgs.nixlore.dev>
References: <383809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383809/commits/52c68a56ab9a3076cc908c6a2bcfec3ceb0343ba
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In order to enable update scripts, the git updater is needed anyway. So
just use fetchgit.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/li/libgpiod/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libgpiod/package.nix b/pkgs/by-name/li/libgpiod/package.nix
index c7cecfe01582..ee331814890b 100644
--- a/pkgs/by-name/li/libgpiod/package.nix
+++ b/pkgs/by-name/li/libgpiod/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchgit,
   autoreconfHook,
   autoconf-archive,
   pkg-config,
@@ -12,9 +12,10 @@ stdenv.mkDerivation rec {
   pname = "libgpiod";
   version = "2.2";
 
-  src = fetchurl {
-    url = "https://git.kernel.org/pub/scm/libs/libgpiod/libgpiod.git/snapshot/libgpiod-${version}.tar.gz";
-    hash = "sha256-rjUynbcCfHQOkMiDuvJ8JjEfBhTmp7EVdxsoGIuZKuw=";
+  src = fetchgit {
+    url = "https://git.kernel.org/pub/scm/libs/libgpiod/libgpiod.git";
+    tag = "v${version}";
+    hash = "sha256-xRuYBbL2jR0ebCMI6MG/flWfhRvs6o5NDsfe6vV9VJo=";
   };
 
   nativeBuildInputs = [
