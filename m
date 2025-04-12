From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libarchive: fix `checkPhase` on sandboxed Darwin
Date: Sat, 12 Apr 2025 18:17:24 +0000
Message-ID: <398188.patch.fe514e6a4aef@nixpkgs.nixlore.dev>
In-Reply-To: <398188@nixpkgs.nixlore.dev>
References: <398188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398188/commits/fe514e6a4aef815f6d9a8e82ebb092439baf4099
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This test fails with the sandbox enabled:
https://gist.github.com/al3xtjames/9bdcd1d38b712010976fa95f4938509e
---
 pkgs/by-name/li/libarchive/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/libarchive/package.nix b/pkgs/by-name/li/libarchive/package.nix
index bf43230d9333..3180ace432a5 100644
--- a/pkgs/by-name/li/libarchive/package.nix
+++ b/pkgs/by-name/li/libarchive/package.nix
@@ -82,6 +82,10 @@ stdenv.mkDerivation (finalAttrs: {
           # only on some aarch64-linux systems?
           "cpio/test/test_basic.c"
           "cpio/test/test_format_newc.c"
+        ]
+        ++ lib.optionals stdenv.hostPlatform.isDarwin [
+          # test won't work in nix sandbox
+          "tar/test/test_copy.c"
         ];
       removeTest = testPath: ''
         substituteInPlace Makefile.am --replace-fail "${testPath}" ""
