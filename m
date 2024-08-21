From: "ilaumjd" <ilaumjd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linearmouse: init at 0.10.0
Date: Wed, 21 Aug 2024 23:04:48 +0000
Message-ID: <336421.patch.d3d9607a3e3c@nixpkgs.nixlore.dev>
In-Reply-To: <336421@nixpkgs.nixlore.dev>
References: <336421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336421/commits/d3d9607a3e3ce10ee1447c98c3a8a41cbfc0a10f
X-GitHub-Login: ilaumjd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linearmouse/package.nix | 46 +++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/li/linearmouse/package.nix

diff --git a/pkgs/by-name/li/linearmouse/package.nix b/pkgs/by-name/li/linearmouse/package.nix
new file mode 100644
index 000000000000..cef1b4f4e7ef
--- /dev/null
+++ b/pkgs/by-name/li/linearmouse/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "linearmouse";
+  version = "0.10.0";
+
+  src = fetchurl {
+    url = "https://github.com/linearmouse/linearmouse/releases/download/v${version}/LinearMouse.dmg";
+    hash = "sha256-Ic0dEQEN1e78H/M2jOg2bEEU+ZtZ6nN6ykMJ+db7afE=";
+  };
+
+  sourceRoot = ".";
+
+  unpackCmd = ''
+    mnt=$(TMPDIR=/tmp mktemp -d -t nix-XXXXXXXXXX)
+
+    function finish {
+      /usr/bin/hdiutil detach $mnt -force
+      rm -rf $mnt
+    }
+    trap finish EXIT
+
+    /usr/bin/hdiutil attach -nobrowse -mountpoint $mnt $src
+    cp -a $mnt/LinearMouse.app $PWD/
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p "$out/Applications"
+    mv LinearMouse.app $out/Applications/
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "The mouse and trackpad utility for Mac";
+    homepage = "https://github.com/linearmouse/linearmouse";
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    platforms = platforms.darwin;
+    maintainers = with maintainers; [ ilaumjd ];
+    license = licenses.mit;
+  };
+}
