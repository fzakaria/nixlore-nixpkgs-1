From: "lukts30" <llukas21307@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virt-v2v: init at 2.6.0
Date: Thu, 03 Oct 2024 16:26:38 +0000
Message-ID: <346205.patch.a3ab6a103f4c@nixpkgs.nixlore.dev>
In-Reply-To: <346205@nixpkgs.nixlore.dev>
References: <346205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346205/commits/a3ab6a103f4cc3b8c48ec7dabdbc581fb90b40ec
X-GitHub-Login: lukts30
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/virt-v2v/package.nix | 106 +++++++++++++++++++++++++++
 1 file changed, 106 insertions(+)
 create mode 100644 pkgs/by-name/vi/virt-v2v/package.nix

diff --git a/pkgs/by-name/vi/virt-v2v/package.nix b/pkgs/by-name/vi/virt-v2v/package.nix
new file mode 100644
index 000000000000..4d6ce4e63f54
--- /dev/null
+++ b/pkgs/by-name/vi/virt-v2v/package.nix
@@ -0,0 +1,106 @@
+{
+  stdenv,
+  lib,
+  testers,
+  fetchurl,
+  pkg-config,
+  makeWrapper,
+  autoreconfHook,
+  bash-completion,
+  OVMF,
+  qemu,
+  ocamlPackages,
+  perl,
+  cpio,
+  getopt,
+  libosinfo,
+  pcre2,
+  libxml2,
+  jansson,
+  glib,
+  libguestfs-with-appliance,
+  cdrkit,
+  nbdkit,
+  withWindowsGuestSupport ? true,
+  pkgsCross, # for rsrvany
+  virtio-win,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "virt-v2v";
+  version = "2.6.0";
+
+  src = fetchurl {
+    url = "https://download.libguestfs.org/virt-v2v/${lib.versions.majorMinor finalAttrs.version}-stable/virt-v2v-${finalAttrs.version}.tar.gz";
+    sha256 = "sha256-W7t/n1QO9UebyH85abtnSY5i7kH/6h8JIAlFQoD1vkU=";
+  };
+
+  postPatch = ''
+    substituteInPlace common/mlv2v/uefi.ml \
+        --replace-fail '/usr/share/OVMF/OVMF_CODE.fd' "${OVMF.firmware}" \
+        --replace-fail '/usr/share/OVMF/OVMF_VARS.fd' "${OVMF.variables}"
+
+    patchShebangs .
+  '';
+
+  nativeBuildInputs =
+    [
+      pkg-config
+      autoreconfHook
+      makeWrapper
+      bash-completion
+      perl
+      libguestfs-with-appliance
+      qemu
+      cpio
+      cdrkit
+      getopt
+    ]
+    ++ (with ocamlPackages; [
+      ocaml
+      findlib
+    ]);
+
+  buildInputs =
+    [
+      libosinfo
+      pcre2
+      libxml2
+      jansson
+      glib
+    ]
+    ++ (with ocamlPackages; [
+      ocaml_libvirt
+      nbd
+    ]);
+
+  postInstall =
+    ''
+      for bin in $out/bin/*; do
+      wrapProgram "$bin" \
+        --prefix PATH : "$out/bin:${
+          lib.makeBinPath [
+            nbdkit
+            qemu
+          ]
+        }"
+      done
+    ''
+    + lib.optionalString withWindowsGuestSupport ''
+      ln -s "${virtio-win}" $out/share/virtio-win
+      ln -s "${pkgsCross.mingwW64.rhsrvany}/bin/" $out/share/virt-tools
+    '';
+
+  PKG_CONFIG_BASH_COMPLETION_COMPLETIONSDIR = "${placeholder "out"}/share/bash-completion/completions";
+
+  passthru.tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
+
+  meta = {
+    homepage = "https://github.com/libguestfs/virt-v2v";
+    description = "Convert guests from foreign hypervisors to run on KVM";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ lukts30 ];
+    platforms = lib.platforms.linux;
+    mainProgram = "virt-v2v";
+  };
+})
