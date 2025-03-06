From: "Andy Zhang" <1329212+zhangbanger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] apio-udev-rules: init at 0.9.5
Date: Thu, 06 Mar 2025 00:29:48 +0000
Message-ID: <387452.patch.16b7eee5f05d@nixpkgs.nixlore.dev>
In-Reply-To: <387452@nixpkgs.nixlore.dev>
References: <387452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387452/commits/16b7eee5f05d7ae9684bf11a8c26912b36f3c653
X-GitHub-Login: zh4ngx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Masum Reza <50095635+JohnRTitor@users.noreply.github.com>

Signed-off-by: John Titor <50095635+JohnRTitor@users.noreply.github.com>
---
 pkgs/by-name/ap/apio-udev-rules/package.nix | 35 +++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/ap/apio-udev-rules/package.nix

diff --git a/pkgs/by-name/ap/apio-udev-rules/package.nix b/pkgs/by-name/ap/apio-udev-rules/package.nix
new file mode 100644
index 000000000000..0e31914a8c9f
--- /dev/null
+++ b/pkgs/by-name/ap/apio-udev-rules/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "apio-udev-rules";
+  version = "0.9.5";
+
+  src = fetchFromGitHub {
+    owner = "FPGAwars";
+    repo = "apio";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-VU4tOszGkw20DWW2SerFsnjFiSkrSwqBcwosGnHJfU8=";
+  };
+
+  dontBuild = true;
+
+  # 80-* renamed to 70-* for uaccess TAG
+  installPhase = ''
+    runHook preInstall
+    install -D apio/resources/80-fpga-ftdi.rules $out/lib/udev/rules.d/70-fpga-ftdi.rules
+    install -D apio/resources/80-fpga-serial.rules $out/lib/udev/rules.d/70-fpga-serial.rules
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "apio udev rules list";
+    homepage = "https://github.com/FPGAwars/apio";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ zh4ngx ];
+  };
+})
