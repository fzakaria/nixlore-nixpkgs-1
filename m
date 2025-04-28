From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cpprest: init at 2.10.19
Date: Mon, 28 Apr 2025 10:31:37 +0000
Message-ID: <402497.patch.f30953489d73@nixpkgs.nixlore.dev>
In-Reply-To: <402497@nixpkgs.nixlore.dev>
References: <402497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402497/commits/f30953489d73d96821122283542bfc8b7511eb9b
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cpprest/package.nix | 47 +++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/cp/cpprest/package.nix

diff --git a/pkgs/by-name/cp/cpprest/package.nix b/pkgs/by-name/cp/cpprest/package.nix
new file mode 100644
index 000000000000..db10fc54ceb1
--- /dev/null
+++ b/pkgs/by-name/cp/cpprest/package.nix
@@ -0,0 +1,47 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  websocketpp,
+  openssl,
+  zlib,
+  boost177,
+}:
+stdenv.mkDerivation {
+  pname = "cpprest";
+  version = "2.10.19";
+
+  src = fetchFromGitHub {
+    owner = "microsoft";
+    repo = "cpprestsdk";
+    rev = "411a109150b270f23c8c97fa4ec9a0a4a98cdecf";
+    sha256 = "09pb16aqs4x6xgsvj6fpwxzqa4px11j5qigcpjsb3hbsbkvsd9nc";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    websocketpp
+    boost177
+    zlib
+  ];
+
+  propagatedBuildInputs = [
+    # Headers include openssl/conf.h
+    openssl
+  ];
+
+  NIX_CFLAGS_COMPILE = "-Wno-format-truncation";
+
+  meta = {
+    description = "Library for cloud-based client-server communication in native code using a modern asynchronous C++ API design.";
+    homepage = "https://github.com/microsoft/cpprestsdk";
+    license = lib.licenses.mit;
+    # Should support darwin too but needs some extra poking to build
+    platforms = lib.platforms.linux;
+    maintainers = [ ];
+  };
+}
