From: "FliegendeWurst" <2012gdwu+github@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wlock: init at 0-unstable-2024-09-13
Date: Fri, 11 Oct 2024 10:18:46 +0000
Message-ID: <347893.patch.633d6568b0d6@nixpkgs.nixlore.dev>
In-Reply-To: <347893@nixpkgs.nixlore.dev>
References: <347893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347893/commits/633d6568b0d6aa4c465c96db17df2c0d2b34d414
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wlock/package.nix | 54 +++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/wl/wlock/package.nix

diff --git a/pkgs/by-name/wl/wlock/package.nix b/pkgs/by-name/wl/wlock/package.nix
new file mode 100644
index 000000000000..bb0712485abf
--- /dev/null
+++ b/pkgs/by-name/wl/wlock/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitea,
+  libxcrypt,
+  pkg-config,
+  wayland,
+  wayland-protocols,
+  libxkbcommon,
+  wayland-scanner,
+}:
+stdenv.mkDerivation rec {
+  pname = "wlock";
+  version = "0-unstable-2024-09-13";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "sewn";
+    repo = "wlock";
+    rev = "be975445fa0da7252f8e13b610c518dd472652d0";
+    hash = "sha256-Xt7Q51RhFG+UXYukxfORIhc4Df86nxtpDhAhaSmI38A=";
+  };
+
+  postPatch = ''
+    substituteInPlace Makefile --replace-fail 'chmod 4755' 'chmod 755'
+  '';
+
+  buildInputs = [
+    libxcrypt
+    wayland
+    wayland-protocols
+    libxkbcommon
+  ];
+
+  strictDeps = true;
+
+  makeFlags = [
+    "PREFIX=$(out)"
+    ("WAYLAND_SCANNER=" + lib.getExe wayland-scanner)
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    wayland-scanner
+  ];
+
+  meta = {
+    description = "Sessionlocker for Wayland compositors that support the ext-session-lock-v1 protocol";
+    license = lib.licenses.gpl3;
+    homepage = "https://codeberg.org/sewn/wlock";
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ fliegendewurst ];
+  };
+}
