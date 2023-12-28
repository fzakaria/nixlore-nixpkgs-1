From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] vegafusion-embed: init at 1.6.9
Date: Thu, 28 Dec 2023 19:09:28 +0000
Message-ID: <277386.patch.9b05b0a4ca5c@nixpkgs.nixlore.dev>
In-Reply-To: <277386@nixpkgs.nixlore.dev>
References: <277386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277386/commits/9b05b0a4ca5c919f215337f069441a50785ad69f
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vegafusion-embed/default.nix              | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/vegafusion-embed/default.nix

diff --git a/pkgs/development/python-modules/vegafusion-embed/default.nix b/pkgs/development/python-modules/vegafusion-embed/default.nix
new file mode 100644
index 000000000000..075b3c088c7c
--- /dev/null
+++ b/pkgs/development/python-modules/vegafusion-embed/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  rustPlatform,
+  protobuf,
+}:
+buildPythonPackage rec {
+  pname = "vegafusion-embed";
+  version = "1.6.9";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "hex-inc";
+    repo = "vegafusion";
+    rev = "v${version}";
+    hash = "sha256-CItZehy5cPIU38dTOBJA5Q6Xp+4R+6OvyxHXS6L/6xc=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit src;
+    name = "${pname}-${version}";
+    hash = "sha256-KiXMEFxKSzKzD5D+EkKcs3GFhIhywGqZXyqB1b2GCf8=";
+  };
+
+  buildAndTestSubdir = "vegafusion-python-embed";
+
+  nativeBuildInputs = with rustPlatform; [
+    cargoSetupHook
+    maturinBuildHook
+    protobuf
+  ];
+
+  meta = {
+    description = "A Python library that embeds the VegaFusion Runtime and select Connection";
+    license = lib.licenses.bsd3;
+    homepage = "https://github.com/hex-inc/vegafusion";
+    maintainers = with lib.maintainers; [ antonmosich ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 60697d9ed8b9..c0b423d3b072 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18358,6 +18358,10 @@ self: super: with self; {
 
   vega-datasets = callPackage ../development/python-modules/vega-datasets { };
 
+  vegafusion-embed = callPackage ../development/python-modules/vegafusion-embed {
+    inherit (pkgs) protobuf;
+  };
+
   vehicle = callPackage ../development/python-modules/vehicle { };
 
   velbus-aio = callPackage ../development/python-modules/velbus-aio { };
