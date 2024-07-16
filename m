From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] impacket-scripts: init at 1.8
Date: Tue, 16 Jul 2024 05:08:15 +0000
Message-ID: <327560.patch.b6ce9846417f@nixpkgs.nixlore.dev>
In-Reply-To: <327560@nixpkgs.nixlore.dev>
References: <327560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327560/commits/b6ce9846417fe89f20f0aa209c42951beb66d695
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/impacket-scripts/package.nix | 46 ++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/im/impacket-scripts/package.nix

diff --git a/pkgs/by-name/im/impacket-scripts/package.nix b/pkgs/by-name/im/impacket-scripts/package.nix
new file mode 100644
index 000000000000..c171c582a081
--- /dev/null
+++ b/pkgs/by-name/im/impacket-scripts/package.nix
@@ -0,0 +1,46 @@
+{ lib
+, stdenvNoCC
+, fetchFromGitLab
+, python3Packages
+, impacket ? python3Packages.impacket
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "impacket-scripts";
+  version = "1.8";
+
+  src = fetchFromGitLab {
+    group = "kalilinux";
+    owner = "packages";
+    repo = "impacket-scripts";
+    rev = "kali/${finalAttrs.version}";
+    hash = "sha256-FBULA2hhdGEICVTWeY0zzc8+gweZpaDWirYajv943vQ=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    while read p; do
+      binName=$(echo "$p" | cut -d/ -f6)
+      scriptName="$(echo "$binName" | cut -d- -f2-).py"
+      script="${impacket}/bin/$scriptName"
+
+      if [ ! -f "$script" ]; then
+        echo "error: $scriptName does not exist at $script"
+        exit 1
+      fi
+      ln -s "$script" "$out/bin/$binName"
+    done <debian/links
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "This package contains links to useful impacket scripts";
+    homepage = "https://www.kali.org/tools/impacket-scripts/";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ emilytrau ];
+    inherit (impacket.meta) platforms;
+  };
+})
