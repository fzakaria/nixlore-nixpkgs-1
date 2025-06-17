From: =?utf-8?q?Frede_Br=C3=A6ndstrup?= <frede@vokalo.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbus-cxx: init at 2.6.1
Date: Tue, 17 Jun 2025 15:54:28 +0000
Message-ID: <417589.patch.89f56d4b736a@nixpkgs.nixlore.dev>
In-Reply-To: <417589@nixpkgs.nixlore.dev>
References: <417589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417589/commits/89f56d4b736a5cf7b8fea7d36e48dbcc2d155a42
X-GitHub-Login: FredeHoey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dbus-cxx/package.nix | 46 ++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/db/dbus-cxx/package.nix

diff --git a/pkgs/by-name/db/dbus-cxx/package.nix b/pkgs/by-name/db/dbus-cxx/package.nix
new file mode 100644
index 000000000000..cd9d60eaa9c3
--- /dev/null
+++ b/pkgs/by-name/db/dbus-cxx/package.nix
@@ -0,0 +1,46 @@
+{
+  fetchFromGitHub,
+  lib,
+  stdenv,
+  cmake,
+  ninja,
+  pkg-config,
+  libsigcxx30,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dbus-cxx";
+  version = "2.6.1";
+
+  src = fetchFromGitHub {
+    owner = "dbus-cxx";
+    repo = "dbus-cxx";
+    tag = finalAttrs.version;
+    hash = "sha256-ug6oDycRi4JTBuqSFTMQCd2k2Q5oziXD16y98Nw6R44=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [ libsigcxx30 ];
+
+  cmakeFlags = [
+    "-GNinja"
+  ];
+
+  meta = {
+    homepage = "https://github.com/dbus-cxx/dbus-cxx";
+    description = "DBus-cxx provides an object-oriented interface to DBus";
+    license = with lib.licenses; [
+      lgpl3Plus
+      # or
+      bsd3
+    ];
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.fredeb ];
+  };
+})
