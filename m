From: "linuxwhata" <5351697+linuxwhata@user.noreply.gitee.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dev-sidecar: init at 2.0.0
Date: Sat, 11 Jan 2025 19:08:34 +0000
Message-ID: <373006.patch.a63537db36a1@nixpkgs.nixlore.dev>
In-Reply-To: <373006@nixpkgs.nixlore.dev>
References: <373006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373006/commits/a63537db36a162d2a762ab49cc05e464a30c9e2f
X-GitHub-Login: LinuxWhatA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/dev-sidecar/package.nix | 37 +++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/de/dev-sidecar/package.nix

diff --git a/pkgs/by-name/de/dev-sidecar/package.nix b/pkgs/by-name/de/dev-sidecar/package.nix
new file mode 100644
index 000000000000..3f3a253ec18d
--- /dev/null
+++ b/pkgs/by-name/de/dev-sidecar/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchurl,
+  appimageTools,
+}:
+
+let
+  pname = "dev-sidecar";
+  version = "2.0.0";
+
+  src = fetchurl {
+    url = "https://github.com/docmirror/dev-sidecar/releases/download/v${version}/DevSidecar-${version}-linux-x86_64.AppImage";
+    hash = "sha256-m/deM/qAQ3Hy2Je8SK0aJrqeuMKAwKI0OnmEH4w3QuI=";
+  };
+
+  appimageContents = appimageTools.extract { inherit pname version src; };
+in
+appimageTools.wrapType2 {
+  inherit src pname version;
+
+  extraInstallCommands = ''
+    install -Dm444 ${appimageContents}/@docmirrordev-sidecar-gui.desktop -t $out/share/applications
+    substituteInPlace $out/share/applications/@docmirrordev-sidecar-gui.desktop \
+      --replace-fail 'Exec=AppRun' 'Exec=dev-sidecar'
+    cp -r ${appimageContents}/usr/share/icons $out/share
+  '';
+
+  meta = {
+    description = "Developer sidecar, proxy https requests to domestic accelerated channels";
+    homepage = "https://github.com/docmirror/dev-sidecar";
+    changelog = "https://github.com/docmirror/dev-sidecar/releases/tag/v${version}";
+    license = lib.licenses.mpl20;
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "dev-sidecar";
+    maintainers = [ lib.maintainers.linuxwhata ];
+  };
+}
