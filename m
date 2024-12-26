From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thrift: fix python3 nativeBuildInputs
Date: Thu, 26 Dec 2024 11:31:48 +0000
Message-ID: <368304.patch.0fb387a49841@nixpkgs.nixlore.dev>
In-Reply-To: <368304@nixpkgs.nixlore.dev>
References: <368304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368304/commits/0fb387a498415fab67dc23df5fa184ee3fbb20fe
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python3.pkgs` appears to have issues with splicing. When building it
in `pkgsCross`, or `pkgsStatic` the derivation uses the `hostPlatform`
variant of `setuptools` as an input, but we want them for `buildPlatform`
instead.
---
 pkgs/by-name/th/thrift/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/th/thrift/package.nix b/pkgs/by-name/th/thrift/package.nix
index bfa5fef27ec1..921366733832 100644
--- a/pkgs/by-name/th/thrift/package.nix
+++ b/pkgs/by-name/th/thrift/package.nix
@@ -8,6 +8,7 @@
   libevent,
   openssl,
   python3,
+  buildPackages,
   cmake,
   pkg-config,
   bison,
@@ -35,7 +36,8 @@ stdenv.mkDerivation rec {
       flex
       pkg-config
       python3
-      python3.pkgs.setuptools
+      # `python3.pkgs` splicing does not work here, so we force buildPackages.
+      buildPackages.python3.pkgs.setuptools
     ]
     ++ lib.optionals (!static) [
       python3.pkgs.twisted
