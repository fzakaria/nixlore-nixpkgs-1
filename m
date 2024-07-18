From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Add temp-throttle package
Date: Thu, 18 Jul 2024 15:57:51 +0000
Message-ID: <328210.patch.6e19108ae75a@nixpkgs.nixlore.dev>
In-Reply-To: <328210@nixpkgs.nixlore.dev>
References: <328210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328210/commits/6e19108ae75ac8de3b1adc8c8f5009110f6f023f
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/temp-throttle/package.nix | 31 +++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/te/temp-throttle/package.nix

diff --git a/pkgs/by-name/te/temp-throttle/package.nix b/pkgs/by-name/te/temp-throttle/package.nix
new file mode 100644
index 000000000000..cb7c96f7e8b3
--- /dev/null
+++ b/pkgs/by-name/te/temp-throttle/package.nix
@@ -0,0 +1,31 @@
+{ lib, stdenv, fetchFromGitHub }:
+
+let version = "3.02";
+in stdenv.mkDerivation {
+  pname = "temp-throttle";
+  inherit version;
+  src = fetchFromGitHub {
+    owner = "Sepero";
+    repo = "temp-throttle";
+    rev = "v${version}";
+    sha256 = "sha256-xy1Wh09FkiZAoYU1KwDeBR5q+rCUQIULejlWdmhi+2o=";
+  };
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/etc
+    mv usr/sbin/temp-throttle $out/bin/
+    mv etc/temp-throttle.conf $out/etc/temp-throttle.conf.example
+
+    runHook postInstall
+  '';
+  meta = {
+    homepage = "https://github.com/Sepero/temp-throttle";
+    description =
+      "Linux shell script for throttling system CPU frequency based on a desired maximum temperature";
+    mainProgram = "temp-throttle";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.Sepero ];
+  };
+}
