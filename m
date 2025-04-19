From: "emaryn" <197520219+emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] reflection-cpp: init at 0.2.0
Date: Sat, 19 Apr 2025 23:56:11 +0000
Message-ID: <400200.patch.1cd1b3ec2a0a@nixpkgs.nixlore.dev>
In-Reply-To: <400200@nixpkgs.nixlore.dev>
References: <400200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400200/commits/1cd1b3ec2a0a41f3fc843ec1bb848fb71246108e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reflection-cpp/package.nix | 28 ++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/re/reflection-cpp/package.nix

diff --git a/pkgs/by-name/re/reflection-cpp/package.nix b/pkgs/by-name/re/reflection-cpp/package.nix
new file mode 100644
index 000000000000..6c0ed16764d9
--- /dev/null
+++ b/pkgs/by-name/re/reflection-cpp/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "reflection-cpp";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "contour-terminal";
+    repo = "reflection-cpp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-q0h8p6xJ1UectRe656B6mT5+QokxR9N8rqzvgwUBugg=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  meta = {
+    description = "C++ static reflection support library";
+    homepage = "https://github.com/contour-terminal/reflection-cpp";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ emaryn ];
+  };
+})
