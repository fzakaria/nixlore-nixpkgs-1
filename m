From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] man-db: Use unspecified/all manual directly layout on FreeBSD
Date: Fri, 16 Aug 2024 01:05:12 +0000
Message-ID: <334985.patch.e9940f7cf34e@nixpkgs.nixlore.dev>
In-Reply-To: <334985@nixpkgs.nixlore.dev>
References: <334985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334985/commits/e9940f7cf34ea15e9fa564ca57b91ac2c7ed9a22
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's unclear if this nixpkgs bundling conventions are compatible with
the BSD layout, but the testcases certainly aren't.

https://gitlab.com/man-db/man-db/-/issues/41
---
 pkgs/tools/misc/man-db/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/misc/man-db/default.nix b/pkgs/tools/misc/man-db/default.nix
index 894481fc3fd4..e88a189854f6 100644
--- a/pkgs/tools/misc/man-db/default.nix
+++ b/pkgs/tools/misc/man-db/default.nix
@@ -61,6 +61,8 @@ stdenv.mkDerivation rec {
     "ac_cv_func__set_invalid_parameter_handler=no"
     "ac_cv_func_posix_fadvise=no"
     "ac_cv_func_mempcpy=no"
+  ] ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
+    "--enable-mandirs="
   ];
 
   preConfigure = ''
