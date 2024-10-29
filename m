From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/35] darwin.libresolv: remove code for macOS < 11
Date: Tue, 29 Oct 2024 15:25:59 +0000
Message-ID: <352129.patch.ba01760b21f9@nixpkgs.nixlore.dev>
In-Reply-To: <352129@nixpkgs.nixlore.dev>
References: <352129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352129/commits/ba01760b21f9c9af04d3cd287c94992680ab8fce
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../apple-source-releases/libresolv/package.nix   | 15 ++++-----------
 1 file changed, 4 insertions(+), 11 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/libresolv/package.nix b/pkgs/os-specific/darwin/apple-source-releases/libresolv/package.nix
index 8bfdeb6bfa27..285ee3b616e3 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/libresolv/package.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/libresolv/package.nix
@@ -1,15 +1,15 @@
 {
   lib,
-  apple-sdk_11,
+  apple-sdk,
   mkAppleDerivation,
 }:
 
 let
-  configd = apple-sdk_11.sourceRelease "configd";
-  Libinfo = apple-sdk_11.sourceRelease "Libinfo";
+  configd = apple-sdk.sourceRelease "configd";
+  Libinfo = apple-sdk.sourceRelease "Libinfo";
 
   # `arpa/nameser_compat.h` is included in the Libc source release instead of libresolv.
-  Libc = apple-sdk_11.sourceRelease "Libc";
+  Libc = apple-sdk.sourceRelease "Libc";
 in
 mkAppleDerivation {
   releaseName = "libresolv";
@@ -27,13 +27,6 @@ mkAppleDerivation {
     ln -s "$NIX_BUILD_TOP/$sourceRoot/nameser.h" "$sourceRoot/arpa/nameser.h"
   '';
 
-  # Remove unsupported availability annotations to support SDK without updated availability headers.
-  postPatch = ''
-    substituteInPlace dns_util.h \
-      --replace-fail 'API_DEPRECATED_BEGIN("dns_util is deprecated.", macos(10.0, 13.0), ios(1.0, 16.0), watchos(1.0, 9.0), tvos(1.0, 16.0))' "" \
-      --replace-fail API_DEPRECATED_END ""
-  '';
-
   env.NIX_CFLAGS_COMPILE = "-I${configd}/dnsinfo -I${Libinfo}/lookup.subproj";
 
   postInstall = ''
