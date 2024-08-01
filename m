From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] recyclarr: add openssl as a runtime dependency
Date: Thu, 01 Aug 2024 10:22:08 +0000
Message-ID: <331498.patch.fb2a35c93307@nixpkgs.nixlore.dev>
In-Reply-To: <331498@nixpkgs.nixlore.dev>
References: <331498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331498/commits/fb2a35c93307cb34eba5a5e6de6abbea47340909
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to reach radarr/sonarr instances that require TLS, recyclarr
fails with the following error:

    No usable version of libssl was found
    Aborted (core dumped)

Add openssl as a runtime dependency to support TLS-protected instances.

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/tools/video/recyclarr/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/video/recyclarr/default.nix b/pkgs/tools/video/recyclarr/default.nix
index aef05e2a731f..9dcdfd799b87 100644
--- a/pkgs/tools/video/recyclarr/default.nix
+++ b/pkgs/tools/video/recyclarr/default.nix
@@ -8,6 +8,7 @@
 , recyclarr
 , git
 , icu
+, openssl
 , testers
 , zlib
 }:
@@ -33,8 +34,8 @@ let
   }."${arch}-${os}_hash";
 
   libPath = {
-    osx = "DYLD_LIBRARY_PATH : ${lib.makeLibraryPath [darwin.ICU zlib]}";
-    linux = "LD_LIBRARY_PATH : ${lib.makeLibraryPath [icu zlib]}";
+    osx = "DYLD_LIBRARY_PATH : ${lib.makeLibraryPath [darwin.ICU openssl zlib]}";
+    linux = "LD_LIBRARY_PATH : ${lib.makeLibraryPath [icu openssl zlib]}";
   }."${os}";
 
 in
