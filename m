From: "tahanonu" <tochipreciousahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] unhide: init at 20220611
Date: Tue, 16 Jul 2024 04:58:31 +0000
Message-ID: <327557.patch.fd13b0bb2622@nixpkgs.nixlore.dev>
In-Reply-To: <327557@nixpkgs.nixlore.dev>
References: <327557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327557/commits/fd13b0bb2622d7a1fb0f74c693ace0e780268c90
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://github.com/YJesus/Unhide/releases/tag/v20220611
---
 pkgs/by-name/un/unhide/package.nix | 64 ++++++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100755 pkgs/by-name/un/unhide/package.nix

diff --git a/pkgs/by-name/un/unhide/package.nix b/pkgs/by-name/un/unhide/package.nix
new file mode 100755
index 000000000000..0cc2084ed78a
--- /dev/null
+++ b/pkgs/by-name/un/unhide/package.nix
@@ -0,0 +1,64 @@
+{
+  cmake,
+  fetchFromGitHub,
+  fetchurl,
+  iproute2,
+  lib,
+  lsof,
+  nettools,
+  pkg-config,
+  procps,
+  psmisc,
+  stdenv,
+}:
+
+let
+  makefile = fetchurl {
+    url = "https://gitlab.archlinux.org/archlinux/packaging/packages/unhide/-/raw/27c25ad5e1c6123e89f1f35423a0d50742ae69e9/Makefile";
+    hash = "sha256-bSo3EzpcsFmVvwyPgjCCDOJLbzNpxJ6Eptp2hNK7ZXk=";
+  };
+in
+stdenv.mkDerivation rec {
+  pname = "unhide";
+  version = "20220611";
+
+  src = fetchFromGitHub {
+    owner = "YJesus";
+    repo = "Unhide";
+    rev = "v${version}";
+    hash = "sha256-v4otbDhKKRLywH6aP+mbMR0olHbW+jk4TXTBY+iaxdo=";
+  };
+
+  postPatch = ''
+    cp ${makefile} Makefile
+  '';
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    iproute2
+    lsof
+    nettools
+    procps
+    psmisc
+  ];
+
+  dontConfigure = true;
+
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+
+  meta = {
+    description = "Forensic tool to find hidden processes and TCP/UDP ports by rootkits/LKMs";
+    homepage = "https://github.com/YJesus/Unhide";
+    changelog = "https://github.com/YJesus/Unhide/blob/${src.rev}/NEWS";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ tochiaha ];
+    mainProgram = "unhide";
+    platforms = lib.platforms.all;
+  };
+}
