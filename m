From: "abalu" <abalu@greenkeypartners.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] hmac_sha256: Init at 2022-04-12
Date: Thu, 01 Aug 2024 16:55:01 +0000
Message-ID: <331556.patch.bef2add9cf73@nixpkgs.nixlore.dev>
In-Reply-To: <331556@nixpkgs.nixlore.dev>
References: <331556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331556/commits/bef2add9cf7374ca31227470500a3180184c70d6
X-GitHub-Login: asishbalu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hm/hmac_sha256/package.nix | 38 +++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/hm/hmac_sha256/package.nix

diff --git a/pkgs/by-name/hm/hmac_sha256/package.nix b/pkgs/by-name/hm/hmac_sha256/package.nix
new file mode 100644
index 000000000000..52daf81fed6d
--- /dev/null
+++ b/pkgs/by-name/hm/hmac_sha256/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenv,
+
+  fetchFromGitHub,
+  fetchpatch,
+
+  cmake,
+  ninja,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = finalAttrs.src.repo;
+  version = "2022-04-12";
+
+  src = fetchFromGitHub {
+    owner = "h5p9sl";
+    repo = "hmac_sha256";
+    rev = "9445307885b86fb997b10f49ada5bee47496950a";
+    hash = "sha256-6Zl5qfd22x5P1+ZlqIyH6w1dcnzOhxMJaARMa7yxShU=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
+  ];
+
+  meta = {
+    description = ''
+      Minimal HMAC-SHA256 implementation in C / C++
+    '';
+    # TODO maintainer, nix@greenkeypartners.io?
+  };
+})
