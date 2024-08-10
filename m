From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xmoji: init at 0.5.1
Date: Sat, 10 Aug 2024 14:35:25 +0000
Message-ID: <333697.patch.a5e85e2ff5ee@nixpkgs.nixlore.dev>
In-Reply-To: <333697@nixpkgs.nixlore.dev>
References: <333697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333697/commits/a5e85e2ff5ee0a401823f1b93c7af241a6da7b98
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xmoji/package.nix | 62 +++++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/xm/xmoji/package.nix

diff --git a/pkgs/by-name/xm/xmoji/package.nix b/pkgs/by-name/xm/xmoji/package.nix
new file mode 100644
index 000000000000..f8558cb8146a
--- /dev/null
+++ b/pkgs/by-name/xm/xmoji/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  fontconfig,
+  harfbuzz,
+  libpng,
+  xcbutil,
+  libXcursor,
+  xcbutilimage,
+  libxkbcommon,
+  xcb-util-cursor,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  name = "xmoji";
+  version = "0.5.1";
+
+  src = fetchFromGitHub {
+    owner = "Zirias";
+    repo = "xmoji";
+    rev =
+      let
+        inherit (lib.versions) majorMinor patch;
+        inherit (finalAttrs) version;
+      in
+      "refs/tags/v${majorMinor version}-${patch version}";
+    hash = "sha256-ZZ1jW97JUv003bAMZZfGWbAAPgeZlpBKREaedFi3R8M=";
+    fetchSubmodules = true;
+  };
+
+  postPatch = ''
+    substituteInPlace zimk/lib/platform.mk \
+      --replace-fail 'PATH:=''$(POSIXPATH)' "#"
+  '';
+
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    fontconfig
+    harfbuzz
+    libXcursor
+    libpng
+    libxkbcommon
+    xcb-util-cursor
+    xcbutil
+    xcbutilimage
+  ];
+
+  makeFlagsArray = [ "prefix=${placeholder "out"}" ];
+
+  meta = {
+    description = "Plain X11 emoji keyboard";
+    homepage = "https://github.com/Zirias/xmoji";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ sigmanificient ];
+    platforms = lib.platforms.linux;
+  };
+})
