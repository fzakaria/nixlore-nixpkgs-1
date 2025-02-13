From: "yugen" <yugen.m7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] unity-test:init at 2.61
Date: Thu, 13 Feb 2025 07:13:15 +0000
Message-ID: <381665.patch.baccfe894040@nixpkgs.nixlore.dev>
In-Reply-To: <381665@nixpkgs.nixlore.dev>
References: <381665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381665/commits/baccfe8940408668cd85bdcba99e03b23411089b
X-GitHub-Login: i01011001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unity-test/package.nix | 28 ++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/un/unity-test/package.nix

diff --git a/pkgs/by-name/un/unity-test/package.nix b/pkgs/by-name/un/unity-test/package.nix
new file mode 100644
index 000000000000..4b0d280276c3
--- /dev/null
+++ b/pkgs/by-name/un/unity-test/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "unity-test";
+  version = "2.6.1";
+
+  src = fetchFromGitHub {
+    owner = "ThrowTheSwitch";
+    repo = "Unity";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-g0ubq7RxGQmL1R6vz9RIGJpVWYsgrZhsTWSrL1ySEug=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  doCheck = true;
+
+  meta = {
+    description = "Unity Unit Testing Framework";
+    homepage = "https://www.throwtheswitch.org/unity";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.i01011001 ];
+  };
+})
