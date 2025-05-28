From: "Petr Hodina" <petr.hodina@luxonis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] miunlocktool: init at 1.5.9-unstable-2025-05-30
Date: Wed, 28 May 2025 05:51:04 +0000
Message-ID: <411647.patch.d48bbfa9bbc1@nixpkgs.nixlore.dev>
In-Reply-To: <411647@nixpkgs.nixlore.dev>
References: <411647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411647/commits/d48bbfa9bbc12d15824cfc8cc92229ad26b5fbaa
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/miunlocktool/package.nix | 44 ++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/mi/miunlocktool/package.nix

diff --git a/pkgs/by-name/mi/miunlocktool/package.nix b/pkgs/by-name/mi/miunlocktool/package.nix
new file mode 100644
index 000000000000..09629337a8fe
--- /dev/null
+++ b/pkgs/by-name/mi/miunlocktool/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  android-tools,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "miunlocktool";
+  version = "1.5.9-unstable-2025-05-30";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "offici5l";
+    repo = "MiUnlockTool";
+    rev = "3f4581341bc380e66b14ebd80f596ea6fd34a32c";
+    hash = "sha256-uXYWYzn5zwzX6yXQjQWV95t9YmEnZqxPRPYoy8M+7Fk=";
+  };
+
+  nativeBuildInputs = with python3Packages; [ setuptools ];
+  dependencies =
+    [ android-tools ]
+    ++ (with python3Packages; [
+      requests
+      colorama
+      pycryptodomex
+    ]);
+
+  installPhase = ''
+    install -Dm0755 MiUnlockTool.py $out/bin/miunlocktool
+    patchShebangs $out/bin/miunlocktool
+
+    wrapProgram $out/bin/miunlocktool \
+      --prefix PATH : ${lib.makeBinPath [ android-tools ]}
+  '';
+
+  meta = {
+    description = "Mi Account Unlock Tool";
+    homepage = "https://github.com/offici5l/MiUnlockTool";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ phodina ];
+    platforms = lib.platforms.all;
+  };
+}
