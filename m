From: "Shahar \"Dawn\" Or" <mightyiampresence@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ggwave: init at unstable-2025-03-21
Date: Wed, 23 Apr 2025 14:56:59 +0000
Message-ID: <401141.patch.4449c1084a2c@nixpkgs.nixlore.dev>
In-Reply-To: <401141@nixpkgs.nixlore.dev>
References: <401141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401141/commits/4449c1084a2c25c86287c0a68a61c9a49b17f02f
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gg/ggwave/package.nix | 36 ++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/gg/ggwave/package.nix

diff --git a/pkgs/by-name/gg/ggwave/package.nix b/pkgs/by-name/gg/ggwave/package.nix
new file mode 100644
index 000000000000..8d567f82b798
--- /dev/null
+++ b/pkgs/by-name/gg/ggwave/package.nix
@@ -0,0 +1,36 @@
+{
+  cmake,
+  fetchFromGitHub,
+  lib,
+  stdenv,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ggwave";
+  version = "unstable-2025-03-21";
+
+  src = fetchFromGitHub {
+    owner = "ggerganov";
+    repo = "ggwave";
+    rev = "bef9afbf0c924160695ef3c84264f5e98c2a0fdf";
+    hash = "sha256-9CCfRfzZ38K5m+2kNAwtyYKw2UlbCyxN+bPwHpKLSJg=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  cmakeFlags = [
+    "-DGGWAVE_BUILD_EXAMPLES=OFF"
+    "-DCMAKE_BUILD_TYPE=Release"
+  ];
+
+  doCheck = true;
+
+  meta = {
+    homepage = "https://github.com/ggerganov/ggwave";
+    changelog = "https://github.com/ggerganov/ggwave/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    description = "Tiny data-over-sound library";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mightyiam ];
+    platforms = lib.platforms.all;
+  };
+})
