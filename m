From: "kintrix007" <kintrix007@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mtkclient: init at 2.0.1
Date: Mon, 16 Dec 2024 23:05:33 +0000
Message-ID: <365723.patch.614ae046958a@nixpkgs.nixlore.dev>
In-Reply-To: <365723@nixpkgs.nixlore.dev>
References: <365723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365723/commits/614ae046958a95aeb9da8c4f45af8d826edd34d9
X-GitHub-Login: kintrix007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mt/mtkclient/package.nix | 62 +++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/mt/mtkclient/package.nix

diff --git a/pkgs/by-name/mt/mtkclient/package.nix b/pkgs/by-name/mt/mtkclient/package.nix
new file mode 100644
index 000000000000..0277b932e917
--- /dev/null
+++ b/pkgs/by-name/mt/mtkclient/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mtkclient";
+  version = "2.0.1";
+
+  src = fetchFromGitHub {
+    owner = "bkerler";
+    repo = "mtkclient";
+    rev = "${finalAttrs.version}";
+    hash = "sha256-cEw+aaJcATtYnu+30usQv0JdTr1EiidrgwYSR49Bw5c=";
+  };
+
+  strictDeps = true;
+
+  buildInputs = [ finalAttrs.python ];
+
+  python = python3.withPackages (
+    ps: with ps; [
+      capstone
+      colorama
+      flake8
+      fusepy
+      keystone-engine
+      mock
+      pycryptodome
+      pycryptodomex
+      pyserial
+      pyside6
+      pyusb
+      setuptools
+      shiboken6
+      unicorn
+      wheel
+    ]
+  );
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp -a . $out
+    ln -s $out/mtk.py $out/bin/mtk
+    ln -s $out/mtk_gui.py $out/bin/mtk_gui
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "MTK reverse engineering and flash tool";
+    homepage = "https://github.com/bkerler/mtkclient";
+    maintainers = with lib.maintainers; [ kintrix ];
+    license = lib.licenses.gpl3Only;
+    mainProgram = "mtk";
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+  };
+})
