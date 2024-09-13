From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] canokey-usbip: init at unstable-2024-03-11
Date: Fri, 13 Sep 2024 21:19:41 +0000
Message-ID: <341670.patch.a40acaa2b626@nixpkgs.nixlore.dev>
In-Reply-To: <341670@nixpkgs.nixlore.dev>
References: <341670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341670/commits/a40acaa2b626cde67411b02799ce104a511808e6
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

canokey-usbip is a program that implements a virtual FIDO2 token over
USB IP. Canokey has special integration with qemu and this tool can be
used for testing FIDO2 tokens in virtualized environments.
---
 pkgs/by-name/ca/canokey-usbip/package.nix | 47 +++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/ca/canokey-usbip/package.nix

diff --git a/pkgs/by-name/ca/canokey-usbip/package.nix b/pkgs/by-name/ca/canokey-usbip/package.nix
new file mode 100644
index 000000000000..99e7b0bd4097
--- /dev/null
+++ b/pkgs/by-name/ca/canokey-usbip/package.nix
@@ -0,0 +1,47 @@
+{
+  cmake,
+  fetchFromGitHub,
+  lib,
+  python3,
+  stdenv,
+  unstableGitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "canokey-usbip";
+  version = "0-unstable-2024-03-11";
+
+  src = fetchFromGitHub {
+    owner = "canokeys";
+    repo = "canokey-usbip";
+    rev = "cc7087277096f185401b05143f9a028711d43557";
+    hash = "sha256-+7sGW2eGelRQ2TDvgUITbPdcsXo7Pp6Pp+r3RmyQAZM=";
+    fetchSubmodules = true;
+  };
+
+  postPatch = ''
+    sed -i 's/COMMAND git describe.*\(>>.*\)/COMMAND echo ${finalAttrs.src.rev} \1/' canokey-core/CMakeLists.txt
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    python3
+  ];
+
+  postInstall = ''
+    install -D --target-directory=$out/bin canokey-usbip
+  '';
+
+  passthru.updateScript = unstableGitUpdater {
+    hardcodeZeroVersion = true;
+  };
+
+  meta = {
+    description = "CanoKey USB/IP Virt Card";
+    homepage = "https://github.com/canokeys/canokey-usbip";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.jmbaur ];
+    mainProgram = "canokey-usbip";
+    platforms = lib.platforms.all;
+  };
+})
