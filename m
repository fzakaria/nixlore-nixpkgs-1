From: "RatCornu" <balthazar.patiachvili@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python312Packages.pillow-avif-plugin: init at 1.4.6
Date: Mon, 10 Mar 2025 14:50:53 +0000
Message-ID: <388710.patch.fae99b2bc964@nixpkgs.nixlore.dev>
In-Reply-To: <388710@nixpkgs.nixlore.dev>
References: <388710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388710/commits/fae99b2bc964b56bc1665805dc506214beba1bcb
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pillow-avif-plugin/default.nix            | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/pillow-avif-plugin/default.nix

diff --git a/pkgs/development/python-modules/pillow-avif-plugin/default.nix b/pkgs/development/python-modules/pillow-avif-plugin/default.nix
new file mode 100644
index 000000000000..3750e1d1dd4c
--- /dev/null
+++ b/pkgs/development/python-modules/pillow-avif-plugin/default.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  libavif,
+  pillow,
+}:
+
+buildPythonPackage rec {
+  pname = "pillow-avif-plugin";
+  version = "1.4.6";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-hVz1DQP2/Bbh/V42SzzqC3n0v5DTn/ISOWlzXYUeCLo=";
+  };
+
+  nativeBuildInputs = [ setuptools ];
+  buildInputs = [ libavif ];
+  propagatedBuildInputs = [ pillow ];
+
+  meta = {
+    description = "Pillow plugin that adds support for AVIF files";
+    homepage = "https://github.com/fdintino/pillow-avif-plugin";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ ratcornu ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 682daa46045e..b311cb6ef80c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11370,6 +11370,8 @@ self: super: with self; {
     inherit (pkgs.xorg) libxcb;
   };
 
+  pillow-avif-plugin = callPackage ../development/python-modules/pillow-avif-plugin { };
+
   pillow-heif = callPackage ../development/python-modules/pillow-heif { };
 
   pillow-jpls = callPackage ../development/python-modules/pillow-jpls { };
