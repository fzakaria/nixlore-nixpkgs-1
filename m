From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cryptsetup: fix tests on zfs
Date: Mon, 05 May 2025 05:07:21 +0000
Message-ID: <404279.patch.1120d4faa7dc@nixpkgs.nixlore.dev>
In-Reply-To: <404279@nixpkgs.nixlore.dev>
References: <404279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404279/commits/1120d4faa7dcbb05c49d460396520eb81cedaad0
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/cryptsetup/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/cr/cryptsetup/package.nix b/pkgs/by-name/cr/cryptsetup/package.nix
index 8ba13330dfe1..16d26bca7865 100644
--- a/pkgs/by-name/cr/cryptsetup/package.nix
+++ b/pkgs/by-name/cr/cryptsetup/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch,
   lvm2,
   json_c,
   asciidoctor,
@@ -43,6 +44,14 @@ stdenv.mkDerivation rec {
   patches = [
     # Allow reading tokens from a relative path, see #167994
     ./relative-token-path.patch
+
+    # Do not use pagesize as fallback for block size.
+    # Remove when https://gitlab.com/cryptsetup/cryptsetup/-/merge_requests/782 is in the latest stable release
+    # Fixes https://gitlab.com/cryptsetup/cryptsetup/-/issues/943
+    (fetchpatch {
+      url = "https://gitlab.com/cryptsetup/cryptsetup/-/commit/a39a0d00e504ad7a89442874f72cf0561d6089c4.diff";
+      hash = "sha256-teQ/uFYrKuS0ksMEv7rP+d9EUuOl3sINsNhDC88P0xw=";
+    })
   ];
 
   postPatch = ''
