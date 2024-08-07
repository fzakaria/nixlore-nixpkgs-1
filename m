From: "BarrOff" <58253563+BarrOff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ypbind-mt: init at 2.7.2
Date: Wed, 07 Aug 2024 22:00:42 +0000
Message-ID: <333099.patch.a62ec9ed4870@nixpkgs.nixlore.dev>
In-Reply-To: <333099@nixpkgs.nixlore.dev>
References: <333099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333099/commits/a62ec9ed4870270039364f11d3a9fb94a4b7f775
X-GitHub-Login: BarrOff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yp/ypbind-mt/package.nix | 45 +++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/yp/ypbind-mt/package.nix

diff --git a/pkgs/by-name/yp/ypbind-mt/package.nix b/pkgs/by-name/yp/ypbind-mt/package.nix
new file mode 100644
index 000000000000..68db0f4aa9b0
--- /dev/null
+++ b/pkgs/by-name/yp/ypbind-mt/package.nix
@@ -0,0 +1,45 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  autoreconfHook,
+  libnsl,
+  libtirpc,
+  libxcrypt,
+  pkg-config,
+  rpcbind,
+  systemdLibs,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "ypbind-mt";
+  version = "2.7.2";
+
+  src = fetchurl {
+    url = "https://github.com/thkukuk/ypbind-mt/releases/download/v${version}/ypbind-mt-${version}.tar.xz";
+    hash = "sha256-Bk8vGFZzxUk9+D9kALeZ86NZ3lYRi2ujfEMnER8vzYs=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    libnsl
+    libtirpc
+    libxcrypt
+    rpcbind
+    systemdLibs
+  ];
+
+  meta = {
+    description = "Multithreaded daemon maintaining the NIS binding informations.";
+    homepage = "https://github.com/thkukuk/ypbind-mt";
+    changelog = "https://github.com/thkukuk/ypbind-mt/blob/master/NEWS";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "ypbind";
+    maintainers = with lib.maintainers; [ BarrOff ];
+    platforms = lib.platforms.linux;
+  };
+}
