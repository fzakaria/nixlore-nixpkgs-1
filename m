From: "Lan Tian" <xuyh0120@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] metee: init at 6.0.1
Date: Wed, 16 Apr 2025 04:58:30 +0000
Message-ID: <399062.patch.e30106c7f831@nixpkgs.nixlore.dev>
In-Reply-To: <399062@nixpkgs.nixlore.dev>
References: <399062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399062/commits/e30106c7f831b14315655240dc1bbec03285d843
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/metee/package.nix | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/me/metee/package.nix

diff --git a/pkgs/by-name/me/metee/package.nix b/pkgs/by-name/me/metee/package.nix
new file mode 100644
index 000000000000..4c4da94e18d3
--- /dev/null
+++ b/pkgs/by-name/me/metee/package.nix
@@ -0,0 +1,30 @@
+{
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  stdenv,
+  cmake,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "metee";
+  version = "6.0.1";
+  src = fetchFromGitHub {
+    owner = "intel";
+    repo = "metee";
+    tag = finalAttrs.version;
+    hash = "sha256-PwIadjg1D7WumqVgkpfnXkdUzIOjzA+b3Jjk30epAE8=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    maintainers = with lib.maintainers; [ xddxdd ];
+    description = "C library to access CSE/CSME/GSC firmware via a MEI interface";
+    homepage = "https://github.com/intel/metee";
+    license = lib.licenses.asl20;
+    changelog = "https://github.com/intel/metee/releases/tag/${finalAttrs.version}";
+    platforms = lib.platforms.linux;
+  };
+})
