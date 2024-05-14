From: "John Napoli" <jnapoli@itsporkroll.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] duplicacy-web init at 1.8.1 https://forum.duplicacy.com/t/duplicacy-web-edition-1-8-1-releases/8419
Date: Tue, 14 May 2024 00:39:55 +0000
Message-ID: <311512.patch.5823d5a4728e@nixpkgs.nixlore.dev>
In-Reply-To: <311512@nixpkgs.nixlore.dev>
References: <311512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311512/commits/5823d5a4728ef1db273860ab9cd3452da027f784
X-GitHub-Login: DogeRam1500
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/duplicacy-web/package.nix | 42 +++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/du/duplicacy-web/package.nix

diff --git a/pkgs/by-name/du/duplicacy-web/package.nix b/pkgs/by-name/du/duplicacy-web/package.nix
new file mode 100644
index 000000000000..22c80970646c
--- /dev/null
+++ b/pkgs/by-name/du/duplicacy-web/package.nix
@@ -0,0 +1,42 @@
+{ stdenv, fetchurl, lib }:
+
+let
+  version = "1.8.1";
+  urls = {
+    x86_64-linux = "https://acrosync.com/duplicacy-web/duplicacy_web_linux_x64_${version}";
+    aarch64-linux = "https://acrosync.com/duplicacy-web/duplicacy_web_linux_arm64_${version}";
+    armv5tel-linux = "https://acrosync.com/duplicacy-web/duplicacy_web_linux_arm_${version}";
+  };
+  hashes = {
+    "x86_64-linux" = "sha256-XgyMlA7rN4YU6bXWP52/9K2LhEigjzgD2xQenGU6dn4=";
+    "aarch64-linux" = "sha256-M2RluQKsP1002khAXwWcrTMeBu8sHgV8d9iYRMw3Zbc=";
+    "armv5tel-linux" = "sha256-O4CHtKiRTciqKehwCNOJciD8wP40cL95n+Qg/NhVSGQ=";
+  };
+in
+
+stdenv.mkDerivation {
+  pname = "duplicacy-web";
+  version = version;
+
+  src = fetchurl {
+    url = urls.${stdenv.hostPlatform.system};
+    sha256 = hashes.${stdenv.hostPlatform.system};
+  };
+
+  phases = [ "installPhase" ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp $src $out/bin/duplicacy-web
+    chmod +x $out/bin/duplicacy-web
+  '';
+
+  meta = with lib; {
+    homepage = "https://duplicacy.com";
+    description = "A new generation cloud backup tool with web-based GUI";
+    platforms = platforms.linux;
+    license = licenses.unfree;
+    maintainers = [ maintainers.DogeRam1500 ];
+    downloadPage = "https://duplicacy.com/download.html";
+  };
+}
