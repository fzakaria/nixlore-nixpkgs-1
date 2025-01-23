From: "ners" <ners@gmx.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libXNVCtrl: init at 565.77
Date: Thu, 23 Jan 2025 10:06:35 +0000
Message-ID: <376064.patch.ad31d029981b@nixpkgs.nixlore.dev>
In-Reply-To: <376064@nixpkgs.nixlore.dev>
References: <376064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376064/commits/ad31d029981b62f9482ec1f1990a1fb4fa301b2b
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../li/libXNVCtrl/0001-libxnvctrl_so.patch    | 26 ++++++++++
 pkgs/by-name/li/libXNVCtrl/package.nix        | 52 +++++++++++++++++++
 2 files changed, 78 insertions(+)
 create mode 100644 pkgs/by-name/li/libXNVCtrl/0001-libxnvctrl_so.patch
 create mode 100644 pkgs/by-name/li/libXNVCtrl/package.nix

diff --git a/pkgs/by-name/li/libXNVCtrl/0001-libxnvctrl_so.patch b/pkgs/by-name/li/libXNVCtrl/0001-libxnvctrl_so.patch
new file mode 100644
index 000000000000..501890d68141
--- /dev/null
+++ b/pkgs/by-name/li/libXNVCtrl/0001-libxnvctrl_so.patch
@@ -0,0 +1,26 @@
+diff --git a/xnvctrl.mk b/xnvctrl.mk
+index e6be2ef..c0921c4 100644
+--- a/xnvctrl.mk
++++ b/xnvctrl.mk
+@@ -39,6 +39,11 @@ XNVCTRL_CFLAGS ?=
+ 
+ LIBXNVCTRL = $(OUTPUTDIR)/libXNVCtrl.a
+ 
++LIBXNVCTRL_SHARED = $(OUTPUTDIR)/libXNVCtrl.so
++LIBXNVCTRL_ABI_VERSION_MAJOR = 0
++LIBXNVCTRL_ABI_VERSION_MINOR = 0
++LIBXNVCTRL_LIBS += -lXext -lX11
++
+ LIBXNVCTRL_SRC = $(XNVCTRL_DIR)/NVCtrl.c
+ 
+ LIBXNVCTRL_OBJ = $(call BUILD_OBJECT_LIST,$(LIBXNVCTRL_SRC))
+@@ -47,3 +52,8 @@ $(eval $(call DEFINE_OBJECT_RULE,TARGET,$(LIBXNVCTRL_SRC)))
+ 
+-$(LIBXNVCTRL) : $(LIBXNVCTRL_OBJ)
++$(LIBXNVCTRL) : $(LIBXNVCTRL_OBJ) $(LIBXNVCTRL_SHARED)
+ 	$(call quiet_cmd,AR) ru $@ $(LIBXNVCTRL_OBJ)
++
++$(LIBXNVCTRL_SHARED) : $(LIBXNVCTRL_OBJ)
++	$(CC) -shared $(CFLAGS) $(LDFLAGS) -Wl,-soname=$(notdir $@).${LIBXNVCTRL_ABI_VERSION_MAJOR} -o $@.$(LIBXNVCTRL_ABI_VERSION_MAJOR).$(LIBXNVCTRL_ABI_VERSION_MINOR).0 $^ $(LIBXNVCTRL_LIBS)
++	ln -s $(notdir $@).$(LIBXNVCTRL_ABI_VERSION_MAJOR).$(LIBXNVCTRL_ABI_VERSION_MINOR).0 $@
++	ln -s $(notdir $@).$(LIBXNVCTRL_ABI_VERSION_MAJOR).$(LIBXNVCTRL_ABI_VERSION_MINOR).0 $@.$(LIBXNVCTRL_ABI_VERSION_MAJOR)
diff --git a/pkgs/by-name/li/libXNVCtrl/package.nix b/pkgs/by-name/li/libXNVCtrl/package.nix
new file mode 100644
index 000000000000..cb79c44772dc
--- /dev/null
+++ b/pkgs/by-name/li/libXNVCtrl/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  xorg,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libXNVCtrl";
+  version = "565.77";
+
+  src = fetchFromGitHub {
+    owner = "NVIDIA";
+    repo = "nvidia-settings";
+    tag = version;
+    hash = "sha256-VUetj3LlOSz/LB+DDfMCN34uA4bNTTpjDrb6C6Iwukk=";
+  };
+
+  patches = [
+    ./0001-libxnvctrl_so.patch
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    xorg.libX11.dev
+    xorg.libXext.dev
+  ];
+  enableParallelBuilding = true;
+
+  sourceRoot = "${src.name}/src/libXNVCtrl";
+
+  installPhase = ''
+    mkdir -p $out/include $out/lib
+    install -Dm 644 *.h -t "$out/include/NVCtrl"
+    cp -Pr _out/*/libXNVCtrl.* -t "$out/lib"
+  '';
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    description = "NVIDIA NV-CONTROL X extension";
+    homepage = "https://github.com/NVIDIA/nvidia-settings";
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ ners ];
+  };
+}
