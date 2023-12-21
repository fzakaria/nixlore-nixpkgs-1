From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] aemu: init at unstable-2023-08-31
Date: Thu, 21 Dec 2023 13:34:17 +0000
Message-ID: <275820.patch.942a2da2ad93@nixpkgs.nixlore.dev>
In-Reply-To: <275820@nixpkgs.nixlore.dev>
References: <275820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275820/commits/942a2da2ad9317359868d7e9c678e7eab192f205
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ae/aemu/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/ae/aemu/package.nix

diff --git a/pkgs/by-name/ae/aemu/package.nix b/pkgs/by-name/ae/aemu/package.nix
new file mode 100644
index 000000000000..91b84ebd42db
--- /dev/null
+++ b/pkgs/by-name/ae/aemu/package.nix
@@ -0,0 +1,28 @@
+{ stdenv
+, fetchFromGitiles
+, cmake
+, lib
+}:
+
+stdenv.mkDerivation {
+  pname = "aemu";
+  version = "unstable-2023-08-31";
+  src = fetchFromGitiles {
+    url = "https://android.googlesource.com/platform/hardware/google/aemu";
+    rev = "caf5a079f321b6c60ab7b4bf6e5516378c6a7b37";
+    hash = "sha256-JE0w9/1cSXDIfyISxE/CHv35gv1xyNwbrW24rAKAZVs=";
+  };
+  cmakeFlags = [
+    "-DAEMU_COMMON_GEN_PKGCONFIG=ON"
+    "-DAEMU_COMMON_BUILD_CONFIG=gfxstream"
+  ];
+  nativeBuildInputs = [ cmake ];
+
+  meta = with lib; {
+    description = "Utility library for common functions used in the Android Emulator";
+    homepage = "https://android.googlesource.com/platform/hardware/google/aemu";
+    license = licenses.asl20;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.mic92 ];
+  };
+}
