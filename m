From: "Petr Hodina" <petr.hodina@luxonis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fp16: init at 0-unstable-2024-20-06
Date: Tue, 25 Mar 2025 10:04:31 +0000
Message-ID: <393036.patch.45e31c2cd129@nixpkgs.nixlore.dev>
In-Reply-To: <393036@nixpkgs.nixlore.dev>
References: <393036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393036/commits/45e31c2cd1291e937997016cf92b97780b195b0b
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fp/fp16/package.nix | 38 ++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/fp/fp16/package.nix

diff --git a/pkgs/by-name/fp/fp16/package.nix b/pkgs/by-name/fp/fp16/package.nix
new file mode 100644
index 000000000000..cdd59d613da7
--- /dev/null
+++ b/pkgs/by-name/fp/fp16/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fp16";
+  version = "0-unstable-2024-20-06";
+
+  src = fetchFromGitHub {
+    owner = "Maratyszcza";
+    repo = "FP16";
+    rev = "98b0a46bce017382a6351a19577ec43a715b6835";
+    sha256 = "sha256-aob776ZGjnH4k/xfsdIcN9+wiuDreUoRBpyzrWGuxKk=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "FP16_BUILD_TESTS" false)
+    (lib.cmakeBool "FP16_BUILD_BENCHMARKS" false)
+    (lib.cmakeBool "FP16_USE_SYSTEM_LIBS" true)
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description = "Header-only library for conversion to/from half-precision floating point formats";
+    homepage = "https://github.com/Maratyszcza/FP16";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ phodina ];
+  };
+})
