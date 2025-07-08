From: "bandithedoge" <bandithedoge@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lv2vst: init at 0-unstable-2020-06-06
Date: Tue, 08 Jul 2025 19:53:47 +0000
Message-ID: <423593.patch.fc2c209c18f1@nixpkgs.nixlore.dev>
In-Reply-To: <423593@nixpkgs.nixlore.dev>
References: <423593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423593/commits/fc2c209c18f1b770678b21345b282456824b04bb
X-GitHub-Login: bandithedoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lv/lv2vst/package.nix | 35 ++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/lv/lv2vst/package.nix

diff --git a/pkgs/by-name/lv/lv2vst/package.nix b/pkgs/by-name/lv/lv2vst/package.nix
new file mode 100644
index 000000000000..93d5a492c383
--- /dev/null
+++ b/pkgs/by-name/lv/lv2vst/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+stdenv.mkDerivation {
+  pname = "lv2vst";
+  version = "0-unstable-2020-06-06";
+
+  src = fetchFromGitHub {
+    owner = "x42";
+    repo = "lv2vst";
+    rev = "30a669a021812da05258519cef9d4202f5ce26c3";
+    fetchSubmodules = false;
+    sha256 = "sha256-WFVscNivFrsADl7w5pSYx9g+UzK2XUBF7x0Iqg8WKiQ=";
+  };
+
+  makeFlags = [
+    "PREFIX=$(out)"
+    "VSTDIR=$(out)/lib/vst"
+  ];
+
+  enableParallelBuilding = true;
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "Experimental LV2 to VST2.x wrapper";
+    homepage = "https://github.com/x42/lv2vst";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ bandithedoge ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
