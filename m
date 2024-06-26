From: "Emilio Ziniades" <emilioz@za.velocitytrade.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openfortivpn-webview: init at 1.2.0-electron
Date: Wed, 26 Jun 2024 10:24:25 +0000
Message-ID: <322616.patch.1aedecc67f09@nixpkgs.nixlore.dev>
In-Reply-To: <322616@nixpkgs.nixlore.dev>
References: <322616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322616/commits/1aedecc67f09f490b1a2809f5a33fde58c948bb2
X-GitHub-Login: emilioziniades
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../op/openfortivpn-webview/package.nix       | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/op/openfortivpn-webview/package.nix

diff --git a/pkgs/by-name/op/openfortivpn-webview/package.nix b/pkgs/by-name/op/openfortivpn-webview/package.nix
new file mode 100644
index 000000000000..1aa49ef9fff1
--- /dev/null
+++ b/pkgs/by-name/op/openfortivpn-webview/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  electron,
+}:
+buildNpmPackage rec {
+  pname = "openfortivpn-webview";
+  version = "1.2.0-electron";
+
+  src = fetchFromGitHub {
+    owner = "gm-vm";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-HheqDjlWxHJS0+OEhRTwANs9dyz3lhhCmWh+YH4itOk=";
+  };
+  sourceRoot = "${src.name}/openfortivpn-webview-electron";
+
+  npmDepsHash = "sha256-Vf8R0+RXHlXwPOnPENw8ooxIXT3kSppQmB2yk5TWEwg=";
+
+  ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
+
+  dontNpmBuild = true;
+
+  postInstall = ''
+    makeWrapper ${electron}/bin/electron $out/bin/openfortivpn-webview \
+        --add-flags $out/lib/node_modules/openfortivpn-webview/index.js
+  '';
+
+  meta = with lib; {
+    description = " Command-line tool to perform SAML single sign-on and retrieve the SVPNCOOKIE needed by openfortivpn.";
+    homepage = "https://github.com/gm-vm/openfortivpn-webview";
+    license = licenses.mit;
+    mainProgram = "openfortivpn-webview";
+    maintainers = with maintainers; [ emilioziniades ];
+  };
+}
