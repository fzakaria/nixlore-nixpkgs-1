From: =?utf-8?b?4py/IGNvcmV5ICh0aGV5L3RoZW0p?= <c@rey.foo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] scroll-reverser: init at 1.9
Date: Wed, 28 May 2025 19:53:06 +0000
Message-ID: <411857.patch.11617fbd2e44@nixpkgs.nixlore.dev>
In-Reply-To: <411857@nixpkgs.nixlore.dev>
References: <411857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411857/commits/11617fbd2e4404fd798b7f95c6c7075026488f35
X-GitHub-Login: stackptr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scroll-reverser/package.nix | 39 +++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/sc/scroll-reverser/package.nix

diff --git a/pkgs/by-name/sc/scroll-reverser/package.nix b/pkgs/by-name/sc/scroll-reverser/package.nix
new file mode 100644
index 000000000000..df6875e0f672
--- /dev/null
+++ b/pkgs/by-name/sc/scroll-reverser/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  unzip,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "scroll-reverser";
+  version = "1.9";
+
+  src = fetchurl {
+    url = "https://web.archive.org/web/20250427052440/https://pilotmoon.com/downloads/ScrollReverser-${finalAttrs.version}.zip";
+    hash = "sha256-CWHbtvjvTl7dQyvw3W583UIZ2LrIs7qj9XavmkK79YU=";
+  };
+
+  dontUnpack = true;
+
+  nativeBuildInputs = [ unzip ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/Applications"
+    unzip -d "$out/Applications" $src
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Tool to reverse the direction of scrolling";
+    homepage = "https://pilotmoon.com/scrollreverser/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      stackptr
+    ];
+    platforms = lib.platforms.darwin;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+})
