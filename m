From: "Ivan Malison" <IvanMalison@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] chip-ota-provider-app: init at 2024.7.2
Date: Thu, 30 Jan 2025 06:21:09 +0000
Message-ID: <377902.patch.bc133cefed0e@nixpkgs.nixlore.dev>
In-Reply-To: <377902@nixpkgs.nixlore.dev>
References: <377902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377902/commits/bc133cefed0e7e93fd320ef5940c59e0a5dd432d
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ch/chip-ota-provider-app/package.nix      | 30 +++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/ch/chip-ota-provider-app/package.nix

diff --git a/pkgs/by-name/ch/chip-ota-provider-app/package.nix b/pkgs/by-name/ch/chip-ota-provider-app/package.nix
new file mode 100644
index 000000000000..f05f33b6d0ef
--- /dev/null
+++ b/pkgs/by-name/ch/chip-ota-provider-app/package.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchurl, libnl, autoPatchelfHook, lib }:
+
+stdenv.mkDerivation rec {
+  pname = "chip-ota-provider-app";
+  version = "2024.7.2";
+
+  src = fetchurl {
+    url = "https://github.com/home-assistant-libs/matter-linux-ota-provider/releases/download/${version}/chip-ota-provider-app-x86-64";
+    sha256 = "sha256-Ao4szcdhur79+ANIjQ9dPi7NLDnbAEUw/ISO2qc7mhc=";
+  };
+
+  dontUnpack = true;
+  dontBuild = true;
+
+  nativeBuildInputs = [ libnl autoPatchelfHook stdenv.cc.cc.lib ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp $src $out/bin/chip-ota-provider-app
+    chmod u+wx $out/bin/chip-ota-provider-app
+  '';
+
+  meta = {
+    description = "Chip OTA Provider App for x86_64 architectures";
+    homepage = "https://github.com/home-assistant-libs/matter-linux-ota-provider";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.imalison ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
