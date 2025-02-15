From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libarchive: work around Darwin weirdness
Date: Sat, 15 Feb 2025 19:55:27 +0000
Message-ID: <382403.patch.d8e1fa7f1989@nixpkgs.nixlore.dev>
In-Reply-To: <382403@nixpkgs.nixlore.dev>
References: <382403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382403/commits/d8e1fa7f198964b3197d0917a0c57f80f50cd36b
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin will sometimes start adding the `com.apple.provenance` xattr to
files, which breaks some of libarchive’s tests.

See https://github.com/libarchive/libarchive/issues/2510
---
 pkgs/by-name/li/libarchive/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/li/libarchive/package.nix b/pkgs/by-name/li/libarchive/package.nix
index bf43230d9333..08b9ba700f58 100644
--- a/pkgs/by-name/li/libarchive/package.nix
+++ b/pkgs/by-name/li/libarchive/package.nix
@@ -82,6 +82,15 @@ stdenv.mkDerivation (finalAttrs: {
           # only on some aarch64-linux systems?
           "cpio/test/test_basic.c"
           "cpio/test/test_format_newc.c"
+        ]
+        # Newer releases of macOS will sometimes add the `com.apple.provenance` xattr to files. It is unknown what
+        # triggers macOS to start doing this to files and folders, but once it starts happening, the xattr is
+        # unavoidable and cannot be removed without disabling SIP. Unfortunately, the presence of this xattr causes the
+        # bsdtar `test_copy` test to fail, so disable the test just in case the system is affected.
+        # Reference: https://eclecticlight.co/2023/05/10/how-macos-now-tracks-the-provenance-of-apps/
+        # Upstream issue: https://github.com/libarchive/libarchive/issues/2510
+        ++ lib.optionals stdenv.hostPlatform.isDarwin [
+          "tar/test/test_copy.c"
         ];
       removeTest = testPath: ''
         substituteInPlace Makefile.am --replace-fail "${testPath}" ""
