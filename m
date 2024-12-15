From: "sharpchen" <rui.chen.sharp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] powershell-editor-services: init at 4.1.0
Date: Sun, 15 Dec 2024 08:36:17 +0000
Message-ID: <365312.patch.c0c964d8ae68@nixpkgs.nixlore.dev>
In-Reply-To: <365312@nixpkgs.nixlore.dev>
References: <365312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365312/commits/c0c964d8ae68a87a9dd2af578f881f44137a8ddb
X-GitHub-Login: sharpchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../po/powershell-editor-services/package.nix | 38 +++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/po/powershell-editor-services/package.nix

diff --git a/pkgs/by-name/po/powershell-editor-services/package.nix b/pkgs/by-name/po/powershell-editor-services/package.nix
new file mode 100644
index 000000000000..cea882e0d8f7
--- /dev/null
+++ b/pkgs/by-name/po/powershell-editor-services/package.nix
@@ -0,0 +1,38 @@
+{
+  stdenvNoCC,
+  fetchzip,
+  lib,
+  powershell,
+  runtimeShell,
+}:
+stdenvNoCC.mkDerivation rec {
+  pname = "powershell-editor-services";
+  version = "4.1.0";
+
+  src = fetchzip {
+    url = "https://github.com/PowerShell/PowerShellEditorServices/releases/download/v${version}/PowerShellEditorServices.zip";
+    hash = "sha256-B6RF4RoJB+C5i6puZhfy6FZzyZ9eMo81dd0XsaIEK6Q=";
+    stripRoot = false;
+  };
+
+  installPhase = ''
+    mkdir -p $out/lib/powershell-editor-services/ $out/bin
+    mv * $out/lib/powershell-editor-services/
+    cat > $out/bin/powershell-editor-services <<EOF
+    #! ${runtimeShell} -e
+    exec ${lib.getExe' powershell "pwsh"} -noprofile -nologo -c "& '$out/lib/powershell-editor-services/PowerShellEditorServices/Start-EditorServices.ps1' \$@"
+    EOF
+    chmod +x $out/bin/powershell-editor-services
+  '';
+
+  meta = with lib; {
+    description = "Common platform for PowerShell development support in any editor or application";
+    homepage = "https://github.com/PowerShell/PowerShellEditorServices";
+    changelog = "https://github.com/PowerShell/PowerShellEditorServices/releases/tag/v${version}";
+    platforms = platforms.unix;
+    license = licenses.mit;
+    maintainers = with maintainers; [ sharpchen ];
+    mainProgram = "powershell-editor-services";
+    sourceProvenance = with sourceTypes; [ binaryBytecode ];
+  };
+}
