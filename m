From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python312Packages.espeakng-loader: init at 0.9.4-unstable-2025-01-17
Date: Mon, 02 Jun 2025 02:25:27 +0000
Message-ID: <413100.patch.ae3db24d8765@nixpkgs.nixlore.dev>
In-Reply-To: <413100@nixpkgs.nixlore.dev>
References: <413100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413100/commits/ae3db24d8765ff3acf80c639c5b3a4f143ee0263
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../espeakng-loader/default.nix               | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/espeakng-loader/default.nix

diff --git a/pkgs/development/python-modules/espeakng-loader/default.nix b/pkgs/development/python-modules/espeakng-loader/default.nix
new file mode 100644
index 000000000000..cf55e4b7d176
--- /dev/null
+++ b/pkgs/development/python-modules/espeakng-loader/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchzip,
+  hatchling,
+}:
+
+let
+  espeak-ng-data = fetchzip {
+    url = "https://github.com/thewh1teagle/espeakng-loader/releases/download/v1.51/espeak-ng-data.tar.gz";
+    hash = "sha256-svGVYg2tY0QQ9vL+1428mlYeSohZU6IKa51NTy8ugiI=";
+  };
+in
+buildPythonPackage {
+  pname = "espeakng-loader";
+  version = "0.9.4-unstable-2025-01-17";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "thewh1teagle";
+    repo = "espeakng-loader";
+    rev = "146599e29be31bf17d99f0bcb7dbb2f92aef3d95";
+    hash = "sha256-YlqlC5/x54y2nz2o4InCXOy802VE2VEDl7SRr3sBcTk=";
+  };
+
+  postPatch = ''
+    cp -r ${espeak-ng-data} src/espeakng_loader/espeak-ng-data
+  '';
+
+  build-system = [ hatchling ];
+
+  pythonImportsCheck = [ "espeakng_loader" ];
+
+  meta = {
+    description = "Provides shared library loader for eSpeak NG";
+    homepage = "https://github.com/thewh1teagle/espeakng-loader";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ emaryn ];
+  };
+}
