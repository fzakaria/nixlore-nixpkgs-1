From: "Albert Safin" <xzfcpw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] libsafec: init at 3.3.0
Date: Sat, 27 Apr 2024 03:47:54 +0000
Message-ID: <307132.patch.9ee4876f0e0c@nixpkgs.nixlore.dev>
In-Reply-To: <307132@nixpkgs.nixlore.dev>
References: <307132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307132/commits/9ee4876f0e0c7ba153ccaf69b42310ee8c25dca0
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsafec/package.nix | 46 ++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/li/libsafec/package.nix

diff --git a/pkgs/by-name/li/libsafec/package.nix b/pkgs/by-name/li/libsafec/package.nix
new file mode 100644
index 000000000000..7d65d84f695e
--- /dev/null
+++ b/pkgs/by-name/li/libsafec/package.nix
@@ -0,0 +1,46 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  fetchpatch,
+  autoreconfHook,
+  perl,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "safeclib";
+  version = "3.3.0";
+
+  src = fetchFromGitHub {
+    owner = "rurban";
+    repo = "safeclib";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-vwMyxGgJvvv2Nlo14HKZtq8YnmAVqAHDvBL6CUmbaYQ=";
+  };
+
+  patches = [
+    # Fix linking error.
+    # Upstreamed in v3.4.0, but intel-opeapi-vtune wants libsafec-3.3.so.3.
+    (fetchpatch {
+      name = "0001-add-pic_flag-to-RETPOLINE-cflags-and-ldflags.patch";
+      url = "https://github.com/rurban/safeclib/commit/23ae79fe84a3fa5d995b8c6b9be70587e37a6cd8.patch";
+      hash = "sha256-iv9OZJT9WILug1vVmUgIh8RxGAx8accwR1R0LOxYqYQ=";
+    })
+  ];
+
+  nativeBuildInputs = [ autoreconfHook ];
+
+  buildInputs = [ perl ];
+
+  env = {
+    CFLAGS = "-Wno-error=dangling-pointer";
+  };
+
+  meta = {
+    description = "Libc extension with all C11 Annex K functions";
+    homepage = "https://github.com/rurban/safeclib";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.xzfc ];
+    platforms = lib.platforms.all;
+  };
+})
