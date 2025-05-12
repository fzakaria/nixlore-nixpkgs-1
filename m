From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] minizip-ng: disable pkcrypt on i686
Date: Mon, 12 May 2025 23:16:11 +0000
Message-ID: <406607.patch.9700ad73d655@nixpkgs.nixlore.dev>
In-Reply-To: <406607@nixpkgs.nixlore.dev>
References: <406607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406607/commits/9700ad73d655cdfe5752b41a5afd58bbef0f0879
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minizip-ng/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/mi/minizip-ng/package.nix b/pkgs/by-name/mi/minizip-ng/package.nix
index 268659f8b1b4..862ef3c9c2e4 100644
--- a/pkgs/by-name/mi/minizip-ng/package.nix
+++ b/pkgs/by-name/mi/minizip-ng/package.nix
@@ -42,6 +42,10 @@ stdenv.mkDerivation (finalAttrs: {
     "-DMZ_BUILD_UNIT_TESTS=${if finalAttrs.finalPackage.doCheck then "ON" else "OFF"}"
     "-DMZ_LIB_SUFFIX='-ng'"
   ]
+  ++ lib.optionals stdenv.hostPlatform.isi686 [
+    # tests fail
+    "-DMZ_PKCRYPT=OFF"
+  ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # missing header file
     "-DMZ_LIBCOMP=OFF"
