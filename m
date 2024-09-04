From: "imad.nyc" <me@imad.nyc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librandombytes: added update script
Date: Wed, 04 Sep 2024 16:48:22 +0000
Message-ID: <339583.patch.d2f8b2670faf@nixpkgs.nixlore.dev>
In-Reply-To: <339583@nixpkgs.nixlore.dev>
References: <339583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339583/commits/d2f8b2670faf094b7dc0019c180deb14ea743c05
X-GitHub-Login: imadnyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librandombytes/package.nix |  2 ++
 pkgs/by-name/li/librandombytes/update.sh   | 11 +++++++++++
 2 files changed, 13 insertions(+)
 create mode 100755 pkgs/by-name/li/librandombytes/update.sh

diff --git a/pkgs/by-name/li/librandombytes/package.nix b/pkgs/by-name/li/librandombytes/package.nix
index f36a94018e75..704fc8638939 100644
--- a/pkgs/by-name/li/librandombytes/package.nix
+++ b/pkgs/by-name/li/librandombytes/package.nix
@@ -51,6 +51,8 @@ stdenv.mkDerivation (finalAttrs: {
     install_name_tool -change "librandombytes-kernel.1.dylib" "$out/lib/librandombytes-kernel.1.dylib" "$out/bin/randombytes-info"
   '';
 
+  passthru.updateScript = ./update.sh;
+
   meta = {
     homepage = "https://randombytes.cr.yp.to/";
     description = "A simple API for applications generating fresh randomness";
diff --git a/pkgs/by-name/li/librandombytes/update.sh b/pkgs/by-name/li/librandombytes/update.sh
new file mode 100755
index 000000000000..6a19e7b56525
--- /dev/null
+++ b/pkgs/by-name/li/librandombytes/update.sh
@@ -0,0 +1,11 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl cacert nix common-updater-scripts --pure
+#shellcheck shell=bash
+
+set -eu -o pipefail
+
+# upstream doesn't use git, but has this file specifically for versioning
+version="$(curl https://randombytes.cr.yp.to/librandombytes-latest-version.txt)"
+
+update-source-version librandombytes "$version"
+
