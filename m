From: "Enric Morales" <me@enric.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] joomla: init at 5.2.3
Date: Tue, 18 Feb 2025 20:59:39 +0000
Message-ID: <383176.patch.e279a1e267a4@nixpkgs.nixlore.dev>
In-Reply-To: <383176@nixpkgs.nixlore.dev>
References: <383176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383176/commits/e279a1e267a4cb77d5acaaab0b4dd3a6ed8c505e
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/joomla/package.nix | 40 ++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/jo/joomla/package.nix

diff --git a/pkgs/by-name/jo/joomla/package.nix b/pkgs/by-name/jo/joomla/package.nix
new file mode 100644
index 000000000000..b340f57de65a
--- /dev/null
+++ b/pkgs/by-name/jo/joomla/package.nix
@@ -0,0 +1,40 @@
+{
+  fetchurl,
+  lib,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "joomla";
+  version = "5.2.3";
+
+  src = fetchurl {
+    url = "https://downloads.joomla.org/cms/joomla${lib.versions.major finalAttrs.version}/${
+      lib.replaceStrings [ "." ] [ "-" ] finalAttrs.version
+    }/Joomla_${
+      lib.replaceStrings [ "." ] [ "-" ] finalAttrs.version
+    }-Stable-Full_Package.tar.gz?format=gz";
+    sha256 = "sha256-j8qToPPxqLuxRkvCdqrVJNDO341PVDex/Vh9+ZV5HAA=";
+  };
+
+  sourceRoot = ".";
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir $out
+    cp -r * $out/
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Open Source CMS Software";
+    homepage = "https://www.joomla.org";
+    maintainers = with lib.maintainers; [
+      kiike
+    ];
+    license = lib.licenses.gpl2;
+    platforms = lib.platforms.all;
+  };
+})
