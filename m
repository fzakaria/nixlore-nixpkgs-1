From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluesnarfer: init at 0.1
Date: Mon, 08 Jul 2024 19:14:27 +0000
Message-ID: <325626.patch.9dbce0c3b66c@nixpkgs.nixlore.dev>
In-Reply-To: <325626@nixpkgs.nixlore.dev>
References: <325626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325626/commits/9dbce0c3b66cf17348558712fc34136c2298f40e
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bluesnarfer/package.nix | 37 +++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/bl/bluesnarfer/package.nix

diff --git a/pkgs/by-name/bl/bluesnarfer/package.nix b/pkgs/by-name/bl/bluesnarfer/package.nix
new file mode 100644
index 000000000000..ba3234e61511
--- /dev/null
+++ b/pkgs/by-name/bl/bluesnarfer/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  bluez,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "bluesnarfer";
+  version = "0.1";
+
+  src = fetchzip {
+    url = "http://www.alighieri.org/tools/bluesnarfer.tar.gz";
+    stripRoot = false;
+    hash = "sha256-HGdrJZohKIsOkLETBdHz80w6vxmG25aMEWXrQlpMgRw=";
+  };
+
+  sourceRoot = finalAttrs.src.name + "/bluesnarfer";
+
+  buildInputs = [ bluez ];
+
+  strictDeps = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 bluesnarfer $out/bin/bluesnarfer
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Bluetooth bluesnarfing utility";
+    homepage = "http://www.alighieri.org/project.html";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ fgaz ];
+    platforms = lib.platforms.linux;
+  };
+})
