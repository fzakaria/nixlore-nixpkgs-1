From: "Joop Kiefte" <ikojba@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dolt-workbench: init at 0.3.20
Date: Fri, 23 May 2025 19:02:53 +0000
Message-ID: <410265.patch.95972a8689d1@nixpkgs.nixlore.dev>
In-Reply-To: <410265@nixpkgs.nixlore.dev>
References: <410265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410265/commits/95972a8689d1c4f84babe44f4f8bde80c6c02908
X-GitHub-Login: LaPingvino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dolt-workbench/package.nix | 49 ++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/do/dolt-workbench/package.nix

diff --git a/pkgs/by-name/do/dolt-workbench/package.nix b/pkgs/by-name/do/dolt-workbench/package.nix
new file mode 100644
index 000000000000..65a272b925ac
--- /dev/null
+++ b/pkgs/by-name/do/dolt-workbench/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  fetchurl,
+  appimageTools,
+  autoPatchelfHook,
+}:
+let
+  pname = "dolt-workbench";
+  version = "0.3.20";
+
+  src = fetchurl {
+    url = "https://github.com/dolthub/dolt-workbench/releases/download/v${version}/Dolt-Workbench-linux-x86_64.AppImage";
+    hash = "sha256-Tgbg2wrfEwyZvdySj0/wlN4y4Pz/94boeCPk0OS34kA=";
+  };
+  appimageContents = appimageTools.extract { inherit pname version src; };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+  extraInstallCommands = ''
+    install -m 444 -D ${appimageContents}/dolt-workbench.desktop -t $out/share/applications
+    substituteInPlace $out/share/applications/dolt-workbench.desktop \
+      --replace-fail 'Exec=AppRun' 'Exec=dolt-workbench'
+    cp -r ${appimageContents}/usr/share/icons $out/share
+  '';
+
+  extraBwrapArgs = [
+    "--bind-try /etc/nixos/ /etc/nixos/"
+  ];
+
+  extraPkgs = pkgs: [
+    pkgs.unzip
+    pkgs.asar
+  ];
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+
+  # vscode likes to kill the parent so that the
+  # gui application isn't attached to the terminal session
+  dieWithParent = false;
+
+  meta = {
+    description = "Web-based UI for Dolt databases";
+    homepage = "https://github.com/dolthub/dolt-workbench";
+    license = lib.licenses.asl20; # Apache License 2.0
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [ lapingvino ];
+    mainProgram = "dolt-workbench";
+  };
+}
