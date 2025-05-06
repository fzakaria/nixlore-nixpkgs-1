From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atf: 0.22 -> 0.23 (#403962)
Date: Tue, 06 May 2025 22:32:36 +0000
Message-ID: <404771.patch.3a5e435d634e@nixpkgs.nixlore.dev>
In-Reply-To: <404771@nixpkgs.nixlore.dev>
References: <404771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404771/commits/3a5e435d634e856b02585434488eb178aba3a43f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/freebsd/atf/releases/tag/atf-0.23
(cherry picked from commit 3ceffaef6b22ea0e0056aa2cca80e1bf81232f25)
---
 pkgs/by-name/at/atf/package.nix | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/at/atf/package.nix b/pkgs/by-name/at/atf/package.nix
index cbae83d9d988..ced8145fa934 100644
--- a/pkgs/by-name/at/atf/package.nix
+++ b/pkgs/by-name/at/atf/package.nix
@@ -10,26 +10,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "atf";
-  version = "0.22";
+  version = "0.23";
 
   src = fetchFromGitHub {
     owner = "freebsd";
     repo = "atf";
     tag = "atf-${finalAttrs.version}";
-    hash = "sha256-vZfBk/lH+04d3NbTUYjAaxwGFHtnagl/kY04hgkE4Iw=";
+    hash = "sha256-g9cXeiCaiyGQXtg6eyrbRQpqk4VLGSFuhfPB+ynbDIo=";
   };
 
-  patches = [
-    # https://github.com/freebsd/atf/issues/88
-    # https://github.com/freebsd/atf/pull/85
-    # Maintainer say it fix some tests in issue 88.
-    ./pr-85.patch
-    (fetchpatch {
-      url = "https://github.com/freebsd/atf/commit/b42c98612cb99fa3f52766a46203263dc1de7187.patch?full_index=1";
-      hash = "sha256-goDPIdIF8vHXDengVIYbxw5W/JT5kfsG5japgtranas=";
-    })
-  ];
-
   postPatch =
     lib.optionalString finalAttrs.doInstallCheck ''
       # Can’t find `c_helpers` in the work folder.
