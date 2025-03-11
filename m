From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smartmontools: fix static build
Date: Tue, 11 Mar 2025 10:10:40 +0000
Message-ID: <388944.patch.56cb21c42b58@nixpkgs.nixlore.dev>
In-Reply-To: <388944@nixpkgs.nixlore.dev>
References: <388944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388944/commits/56cb21c42b58073d2c9b5bfffdbe600c5a388f6a
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`systemdLibs` is not available for static linking, so remove it when building
`pkgsStatic.smartmontools` or similar.
---
 pkgs/tools/system/smartmontools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/system/smartmontools/default.nix b/pkgs/tools/system/smartmontools/default.nix
index 0ef4f8d72c5c..d4b80e17bc96 100644
--- a/pkgs/tools/system/smartmontools/default.nix
+++ b/pkgs/tools/system/smartmontools/default.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ autoreconfHook ];
   buildInputs =
-    lib.optionals stdenv.hostPlatform.isLinux [ systemdLibs ]
+    lib.optionals (lib.meta.availableOn stdenv.hostPlatform systemdLibs) [ systemdLibs ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       IOKit
       ApplicationServices
