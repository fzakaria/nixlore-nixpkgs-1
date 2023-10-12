From: "Alexandros Liarokapis" <liarokapis.v@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tslib: init at 1.22
Date: Thu, 12 Oct 2023 02:59:18 +0000
Message-ID: <260580.patch.9b8096e5c515@nixpkgs.nixlore.dev>
In-Reply-To: <260580@nixpkgs.nixlore.dev>
References: <260580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260580/commits/9b8096e5c5155f17caf930a5e30112800e4775b0
X-GitHub-Login: liarokapisv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This library is used to access touch screen devices
in the case of missing driver support. It is currently used
by some Qt6 libraries.
---
 pkgs/by-name/ts/tslib/package.nix | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/ts/tslib/package.nix

diff --git a/pkgs/by-name/ts/tslib/package.nix b/pkgs/by-name/ts/tslib/package.nix
new file mode 100644
index 000000000000..b8f6a980f108
--- /dev/null
+++ b/pkgs/by-name/ts/tslib/package.nix
@@ -0,0 +1,26 @@
+{ lib, fetchFromGitHub, stdenv, cmake }:
+
+stdenv.mkDerivation rec {
+
+  pname = "tslib";
+  version = "1.22";
+
+  src = fetchFromGitHub {
+    owner = "libts";
+    repo = "tslib";
+    rev = version;
+    hash = "sha256-fiEC8WakW1ApNSTqaGVQXmbiVd3rqSF2dpunUfw296Q=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  meta = {
+    homepage = "http://www.tslib.org";
+    description = "C library for filtering touchscreen events";
+    license = lib.licenses.lgpl21;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [ liarokapisv ];
+  };
+}
