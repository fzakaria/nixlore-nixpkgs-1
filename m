From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] python312Packages.factorio-rcon-py: init at 2.1.3
Date: Wed, 13 Nov 2024 00:59:55 +0000
Message-ID: <355563.patch.6e6dd9d26e41@nixpkgs.nixlore.dev>
In-Reply-To: <355563@nixpkgs.nixlore.dev>
References: <355563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355563/commits/6e6dd9d26e418f1f6b0860070c06d25d6bf17d88
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../factorio-rcon-py/default.nix              | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/factorio-rcon-py/default.nix

diff --git a/pkgs/development/python-modules/factorio-rcon-py/default.nix b/pkgs/development/python-modules/factorio-rcon-py/default.nix
new file mode 100644
index 000000000000..be36f975c51e
--- /dev/null
+++ b/pkgs/development/python-modules/factorio-rcon-py/default.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  nix-update-script,
+}:
+buildPythonPackage rec {
+  pname = "factorio-rcon-py";
+  version = "2.1.3";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit version;
+    pname = "factorio_rcon_py";
+    hash = "sha256-hL/ELSrfzQFmC9QDZSxkU/a+K0dIF+IU51IG8CsVEsM=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "factorio_rcon" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Simple Factorio RCON client";
+    homepage = "https://github.com/mark9064/factorio-rcon-py";
+    changelog = "https://github.com/mark9064/factorio-rcon-py/releases/tag/v${version}";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [ pyrox0 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3ffb3f46b0c3..9950d04957d6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4361,6 +4361,8 @@ self: super: with self; {
 
   face-recognition-models = callPackage ../development/python-modules/face-recognition/models.nix { };
 
+  factorio-rcon-py = callPackage ../development/python-modules/factorio-rcon-py { };
+
   factory-boy = callPackage ../development/python-modules/factory-boy { };
 
   fairscale = callPackage ../development/python-modules/fairscale { };
