From: "arne" <noreply@null.arnes.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] supercollider: use wrapQtAppsHook when building
Date: Thu, 29 May 2025 17:49:31 +0000
Message-ID: <412141.patch.1b450cd79864@nixpkgs.nixlore.dev>
In-Reply-To: <412141@nixpkgs.nixlore.dev>
References: <412141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412141/commits/1b450cd798644fae74bd7127eba25a278df8d9c9
X-GitHub-Login: rrrnld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/supercollider/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/interpreters/supercollider/default.nix b/pkgs/development/interpreters/supercollider/default.nix
index a2931b5b5b6a..e2aaa51be75e 100644
--- a/pkgs/development/interpreters/supercollider/default.nix
+++ b/pkgs/development/interpreters/supercollider/default.nix
@@ -12,6 +12,7 @@
   fftw,
   curl,
   gcc,
+  libsForQt5,
   libXt,
   qtbase,
   qttools,
@@ -51,6 +52,7 @@ mkDerivation rec {
     cmake
     pkg-config
     qttools
+    libsForQt5.wrapQtAppsHook
   ] ++ lib.optionals useSCEL [ emacs ];
 
   buildInputs = [
