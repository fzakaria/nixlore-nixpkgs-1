From: "Radik Islamov" <vizid1337@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.ufal-chu-liu-edmonds: init at 1.0.3
Date: Sat, 08 Jun 2024 18:35:24 +0000
Message-ID: <318339.patch.d473784f5c6b@nixpkgs.nixlore.dev>
In-Reply-To: <318339@nixpkgs.nixlore.dev>
References: <318339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318339/commits/d473784f5c6bfa391d49703f2f9c5ee6ff1fa1eb
X-GitHub-Login: ViZiD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ufal-chu-liu-edmonds/default.nix          | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/ufal-chu-liu-edmonds/default.nix

diff --git a/pkgs/development/python-modules/ufal-chu-liu-edmonds/default.nix b/pkgs/development/python-modules/ufal-chu-liu-edmonds/default.nix
new file mode 100644
index 000000000000..7eca9f144b1d
--- /dev/null
+++ b/pkgs/development/python-modules/ufal-chu-liu-edmonds/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  numpy,
+}:
+
+buildPythonPackage rec {
+  pname = "ufal-chu-liu-edmonds";
+  version = "1.0.3";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "ufal.chu_liu_edmonds";
+    inherit version;
+    hash = "sha256-v3tv6cYWoFPPgaO6KXR2uUk3MsZ458Tz5wKeFW8fzNE=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [ numpy ];
+
+  checkPhase = ''
+    runHook preCheck
+    cd tests
+    python test.py
+    runHook postCheck
+  '';
+
+  pythonImportsCheck = [ "ufal.chu_liu_edmonds" ];
+
+  meta = with lib; {
+    description = "Bindings to Chu-Liu-Edmonds algorithm from TurboParser";
+    homepage = "https://github.com/ufal/chu_liu_edmonds";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ vizid ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 90a852fc9c91..a0dce74ad65d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16432,6 +16432,8 @@ self: super: with self; {
     inherit (pkgs.xorg) libX11 libXext;
   };
 
+  ufal-chu-liu-edmonds = callPackage ../development/python-modules/ufal-chu-liu-edmonds { };
+
   ufmt = callPackage ../development/python-modules/ufmt { };
 
   ufo2ft = callPackage ../development/python-modules/ufo2ft { };
