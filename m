From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libblake3: init at 1.5.4
Date: Tue, 08 Oct 2024 13:30:08 +0000
Message-ID: <347282.patch.8f1ac5e921ee@nixpkgs.nixlore.dev>
In-Reply-To: <347282@nixpkgs.nixlore.dev>
References: <347282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347282/commits/8f1ac5e921ee8975a2cdbcf93a8c6033e121312d
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libblake3/package.nix | 45 +++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/li/libblake3/package.nix

diff --git a/pkgs/by-name/li/libblake3/package.nix b/pkgs/by-name/li/libblake3/package.nix
new file mode 100644
index 000000000000..bd03de8f4956
--- /dev/null
+++ b/pkgs/by-name/li/libblake3/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  fetchFromGitHub,
+  fetchpatch,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libblake3";
+  version = "1.5.4";
+
+  src = fetchFromGitHub {
+    owner = "BLAKE3-team";
+    repo = "BLAKE3";
+    rev = "refs/tags/${finalAttrs.version}";
+    hash = "sha256-WatbhExS0j2neYsrfbNhYxrckLiXHwQBjctuowtQW+U=";
+  };
+
+  sourceRoot = finalAttrs.src.name + "/c";
+
+  patches = [
+    # Fix pkg-config for absolute CMAKE_INSTALL_*DIR
+    (fetchpatch {
+      url = "https://github.com/BLAKE3-team/BLAKE3/commit/aa3e8ec32a389461babde3789d6ac50ee3c38662.patch";
+      hash = "sha256-V8o85EnRoqYvatqYwdr7h2TBwSOSlKrqfJWPPkQhU+c=";
+      stripLen = 1;
+    })
+  ];
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  meta = {
+    description = "Official C implementation of BLAKE3";
+    homepage = "https://github.com/BLAKE3-team/BLAKE3/tree/master/c";
+    license = with lib.licenses; [
+      asl20
+      cc0
+    ];
+    maintainers = with lib.maintainers; [ fgaz ];
+    platforms = lib.platforms.all;
+  };
+})
