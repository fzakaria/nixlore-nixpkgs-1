From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libcapsule: init at 0.20240806.0
Date: Wed, 28 Aug 2024 18:23:39 +0000
Message-ID: <337995.patch.4acf1d010901@nixpkgs.nixlore.dev>
In-Reply-To: <337995@nixpkgs.nixlore.dev>
References: <337995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337995/commits/4acf1d01090190377587d4693d900fdfdf954c36
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcapsule/package.nix | 72 ++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/li/libcapsule/package.nix

diff --git a/pkgs/by-name/li/libcapsule/package.nix b/pkgs/by-name/li/libcapsule/package.nix
new file mode 100644
index 000000000000..bd1cfc564fc2
--- /dev/null
+++ b/pkgs/by-name/li/libcapsule/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  autoreconfHook,
+  autoconf-archive,
+  elfutils,
+  getopt,
+  gtk-doc,
+  intltool,
+  libtool,
+  makeWrapper,
+  patchelf,
+  pkg-config,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libcapsule";
+  version = "0.20240806.0";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.collabora.com";
+    owner = "vivek";
+    repo = "libcapsule";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-aJV1u047hCVZhuLvAKe8JvoLe/vGkuuCs/LvD+bLTGU=";
+  };
+  
+  postPatch = ''
+    patchShebangs data
+  '';
+
+  configureFlags = [ "--enable-host-prefix=no" ];
+
+  nativeBuildInputs = [
+    autoreconfHook
+    autoconf-archive
+    getopt
+    gtk-doc
+    intltool
+    libtool
+    makeWrapper
+    patchelf
+    pkg-config
+  ];
+
+  buildInputs = [
+    elfutils
+  ];
+
+  postInstall = ''
+    # Manually remove /build/source/tests/.libs from the rpath of this specific test binary
+    patchelf --shrink-rpath --allowed-rpath-prefixes /nix/store $out/libexec/installed-tests/libcapsule/tests/libcapsule-test-dependent-runpath.so.1
+
+    # Tell programs where to find files
+    wrapProgram $out/bin/capsule-init-project \
+      --prefix PATH : ${lib.makeBinPath [ getopt pkg-config ]} \
+      --set CAPSULE_MKINC $out/share/libcapsule/ \
+      --set CAPSULE_SYMBOLS_TOOL $out/bin/capsule-symbols \
+      --set CAPSULE_VERSION_TOOL $out/bin/capsule-version
+    wrapProgram $out/bin/capsule-mkstublib \
+      --prefix PATH : ${lib.makeBinPath [ pkg-config ]} \
+      --set CAPSULE_SYMBOLS_TOOL $out/bin/capsule-symbols
+  '';
+
+  meta = {
+    description = "Segregated dynamic linking library";
+    homepage = "https://gitlab.collabora.com/vivek/libcapsule";
+    mainProgram = "capsule-init-project";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ pandapip1 ];
+  };
+})
