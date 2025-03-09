From: "Svenum" <s.ziegler@holypenguin.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fw-fanctrl: init at 1.0.3
Date: Sun, 09 Mar 2025 19:48:50 +0000
Message-ID: <388514.patch.43b1db710b28@nixpkgs.nixlore.dev>
In-Reply-To: <388514@nixpkgs.nixlore.dev>
References: <388514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388514/commits/43b1db710b28935597507cf94e57c35efe261e9a
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fw/fw-fanctrl/package.nix | 43 ++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/fw/fw-fanctrl/package.nix

diff --git a/pkgs/by-name/fw/fw-fanctrl/package.nix b/pkgs/by-name/fw/fw-fanctrl/package.nix
new file mode 100644
index 000000000000..172d67e7ad02
--- /dev/null
+++ b/pkgs/by-name/fw/fw-fanctrl/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  python3Packages,
+  fw-ectool,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonPackage rec {
+  pname = "fw-fanctrl";
+  version = "1.0.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "TamtamHero";
+    repo = "fw-fanctrl";
+    tag = "v${version}";
+    hash = "sha256-TDVULNb/oH66/UX20mC89NSx8YPe8mPwNCB9+phavP4=";
+  };
+
+  build-system = [ python3Packages.setuptools ];
+
+  dependencies = [ python3Packages.jsonschema ];
+
+  makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ fw-ectool ]}" ];
+
+  postInstall = ''
+    mkdir -p $out/share/fw-fanctrl
+    install -m 644 $src/src/fw_fanctrl/_resources/config.json $out/share/fw-fanctrl/config.json
+    install -m 755 $src/services/system-sleep/fw-fanctrl-suspend $out/share/fw-fanctrl/fw-fanctrl-suspend
+    patchShebangs --build $out/share/fw-fanctrl/fw-fanctrl-suspend
+    substituteInPlace $out/share/fw-fanctrl/fw-fanctrl-suspend \
+      --replace-fail '"%PYTHON_SCRIPT_INSTALLATION_PATH%"' $out/bin/fw-fanctrl
+  '';
+
+  meta = {
+    mainProgram = "fw-fanctrl";
+    homepage = "https://github.com/TamtamHero/fw-fanctrl";
+    description = "Simple systemd service to better control Framework Laptop's fan(s)";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.Svenum ];
+  };
+}
