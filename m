From: "Sh0g0-1758" <shouryagoel10000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tslib: init at 1.23
Date: Sun, 29 Sep 2024 14:27:30 +0000
Message-ID: <345302.patch.622761d77606@nixpkgs.nixlore.dev>
In-Reply-To: <345302@nixpkgs.nixlore.dev>
References: <345302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345302/commits/622761d77606a6a7e6fbd43ed64fbd80e96fbcde
X-GitHub-Login: Sh0g0-1758
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ts/tslib/package.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/ts/tslib/package.nix

diff --git a/pkgs/by-name/ts/tslib/package.nix b/pkgs/by-name/ts/tslib/package.nix
new file mode 100644
index 000000000000..3e94b24e5dca
--- /dev/null
+++ b/pkgs/by-name/ts/tslib/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tslib";
+  version = "1.23";
+  hash = "sha256-2YJDADh/WCksAEIjngAdji98YGmwjpvxSBZkxAwFc7k=";
+
+  src = fetchFromGitHub {
+    owner = "libts";
+    repo = finalAttrs.pname;
+    rev = finalAttrs.version;
+    sha256 = finalAttrs.hash;
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  meta = {
+    description = "Touchscreen access library";
+    homepage = "http://www.tslib.org/";
+    license = lib.licenses.lgpl21;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ shogo ];
+  };
+})
