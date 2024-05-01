From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openssh: set proper path to `passwd`
Date: Wed, 01 May 2024 21:53:59 +0000
Message-ID: <308376.patch.188ec4443296@nixpkgs.nixlore.dev>
In-Reply-To: <308376@nixpkgs.nixlore.dev>
References: <308376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308376/commits/188ec44432968e4bb605cbbd46b5ea9545a3c83a
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes possible for a user to deal with an expired password.
Fixes #308247.
---
 pkgs/tools/networking/openssh/common.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
index 5c7b3ecb1d35..7aa1a30d1c95 100644
--- a/pkgs/tools/networking/openssh/common.nix
+++ b/pkgs/tools/networking/openssh/common.nix
@@ -27,6 +27,7 @@
 , libkrb5
 , libfido2
 , libxcrypt
+, shadow
 , hostname
 , nixosTests
 , withFIDO ? stdenv.hostPlatform.isUnix && !stdenv.hostPlatform.isMusl
@@ -86,6 +87,7 @@ stdenv.mkDerivation {
     "--with-mantype=man"
     "--with-libedit=yes"
     "--disable-strip"
+    "ac_cv_path_PATH_PASSWD_PROG=${shadow}/bin/passwd"
     (lib.withFeature withPAM "pam")
     (lib.enableFeature dsaKeysSupport "dsa-keys")
   ] ++ lib.optional (etcDir != null) "--sysconfdir=${etcDir}"
