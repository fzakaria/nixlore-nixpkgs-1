From: "Stefano Mazzucco" <stefano@curso.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qrencode: update src url, use autoreconfHook
Date: Sat, 24 May 2025 16:53:36 +0000
Message-ID: <410581.patch.44d07f6997a2@nixpkgs.nixlore.dev>
In-Reply-To: <410581@nixpkgs.nixlore.dev>
References: <410581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410581/commits/44d07f6997a264f2828775292ac6fffd44dbcfd2
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The source tarball is no longer available at <https://fukuchi.org/works/qrencode/qrencode-4.1.1.tar.gz>.

```
$ curl -I 'https://fukuchi.org/works/qrencode/qrencode-4.1.1.tar.gz'
HTTP/1.1 404 Not Found
Date: Sat, 17 May 2025 07:13:20 GMT
Server: Apache/2.4.62 (Debian)
Strict-Transport-Security: max-age=31536000
Content-Type: text/html; charset=iso-8859-
```

However, we can download it from the official repository on GitHub as mentioned in the project's home page[1].

To make the package build, we use autoreconfHook to mimic the repo's `autogen.sh` because the GitHub repo does not contain the configure script as mentioned in the project's README[2]:

> If there is no "configure" script in the source code directory, run
> "autogen.sh" at first to generate it - this is mandatory if you downloaded
> the source from GitHub.

[1] https://web.archive.org/web/20250413215821/https://fukuchi.org/en/works/qrencode/
[2] https://github.com/fukuchi/libqrencode/blob/50b3e5725cafccfde038c0833cdaa5b1c28491e2/README.md#compile--install

(cherry picked from commit 04db9fed9e8a9ef0dae2c829b0abe864e2e7f9df)
---
 pkgs/development/libraries/qrencode/default.nix | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/qrencode/default.nix b/pkgs/development/libraries/qrencode/default.nix
index a5e5c2042323..19ea6c39376d 100644
--- a/pkgs/development/libraries/qrencode/default.nix
+++ b/pkgs/development/libraries/qrencode/default.nix
@@ -1,12 +1,13 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
   pkg-config,
   SDL2,
   libpng,
   libiconv,
   libobjc,
+  autoreconfHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: rec {
@@ -20,12 +21,17 @@ stdenv.mkDerivation (finalAttrs: rec {
     "dev"
   ];
 
-  src = fetchurl {
-    url = "https://fukuchi.org/works/qrencode/qrencode-${version}.tar.gz";
-    sha256 = "sha256-2kSO1PUqumvLDNSMrA3VG4aSvMxM0SdDFAL8pvgXHo4=";
+  src = fetchFromGitHub {
+    owner = "fukuchi";
+    repo = "libqrencode";
+    rev = "v${version}";
+    hash = "sha256-nbrmg9SqCqMrLE7WCfNEzMV/eS9UVCKCrjBrGMzAsLk";
   };
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    autoreconfHook
+  ];
 
   buildInputs = [
     libiconv
