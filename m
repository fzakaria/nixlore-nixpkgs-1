From: "eilvelia" <hi@eilvelia.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nq: 0.5 -> 1.0
Date: Sun, 29 Dec 2024 17:38:04 +0000
Message-ID: <369192.patch.0401c5caa68b@nixpkgs.nixlore.dev>
In-Reply-To: <369192@nixpkgs.nixlore.dev>
References: <369192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369192/commits/0401c5caa68be20a912ef3227786cb4a6456eed7
X-GitHub-Login: eilvelia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: in the 1.0 release, the fq and tq utilities have been renamed to
nqtail and nqterm respectively.

This also enables doCheck and adds meta.changelog.
---
 .../manual/release-notes/rl-2505.section.md   |  2 ++
 pkgs/by-name/nq/nq/package.nix                | 29 +++++++++++++------
 2 files changed, 22 insertions(+), 9 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 834066df59ac..c859178176cf 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -249,6 +249,8 @@
   [Prisma ORM upgrade guide](https://www.prisma.io/docs/orm/more/upgrade-guides/upgrading-versions/upgrading-to-prisma-6)
   for more information.
 
+- `nq` was updated to 1.0, which renames the `fq` and `tq` utilities to `nqtail` and `nqterm` respectively.
+
 - `zf` was updated to 0.10.2, which includes breaking changes from the [0.10.0 release](https://github.com/natecraddock/zf/releases/tag/0.10.0).
   `zf` no longer does Unicode normalization of the input and no longer supports terminal escape sequences in the `ZF_PROMPT` environment variable.
 
diff --git a/pkgs/by-name/nq/nq/package.nix b/pkgs/by-name/nq/nq/package.nix
index 03a7039259cd..28e2b1eefc7f 100644
--- a/pkgs/by-name/nq/nq/package.nix
+++ b/pkgs/by-name/nq/nq/package.nix
@@ -2,28 +2,39 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  perl, # for tests
 }:
 
 stdenv.mkDerivation rec {
   pname = "nq";
-  version = "0.5";
+
+  version = "1.0";
+
   src = fetchFromGitHub {
-    owner = "chneukirchen";
+    owner = "leahneukirchen";
     repo = "nq";
     rev = "v${version}";
-    sha256 = "sha256-g14t2Wy2GwiqnfEDiLAPGehzUgK6mLC+5PAZynez62s=";
+    hash = "sha256-gdVBSE2a4rq46o0uO9ICww6zicVgn6ykf4CeJ/MmiF4=";
   };
+
+  nativeCheckInputs = [ perl ];
+
   makeFlags = [ "PREFIX=$(out)" ];
+
   postPatch = ''
-    sed -i tq \
+    sed -i nqterm \
       -e 's|\bnq\b|'$out'/bin/nq|g' \
-      -e 's|\bfq\b|'$out'/bin/fq|g'
+      -e 's|\bnqtail\b|'$out'/bin/nqtail|g'
   '';
-  meta = with lib; {
+
+  doCheck = true;
+
+  meta = {
     description = "Unix command line queue utility";
-    homepage = "https://github.com/chneukirchen/nq";
-    license = licenses.publicDomain;
-    platforms = platforms.all;
+    homepage = "https://github.com/leahneukirchen/nq";
+    changelog = "https://github.com/leahneukirchen/nq/blob/v${version}/NEWS.md";
+    license = lib.licenses.publicDomain;
+    platforms = lib.platforms.all;
     maintainers = [ ];
   };
 }
