From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.pyluwen: init at 0.7.11
Date: Wed, 02 Jul 2025 05:55:21 +0000
Message-ID: <421689.patch.5788f48b9668@nixpkgs.nixlore.dev>
In-Reply-To: <421689@nixpkgs.nixlore.dev>
References: <421689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421689/commits/5788f48b96684b42a035a88a3122e090aa55f4c4
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyluwen/default.nix        | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyluwen/default.nix

diff --git a/pkgs/development/python-modules/pyluwen/default.nix b/pkgs/development/python-modules/pyluwen/default.nix
new file mode 100644
index 000000000000..329e5ecb898a
--- /dev/null
+++ b/pkgs/development/python-modules/pyluwen/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  runCommand,
+  fetchFromGitHub,
+  rustPlatform,
+  maturin,
+  protobuf_30,
+}:
+buildPythonPackage rec {
+  pname = "pyluwen";
+  version = "0.7.11";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "tenstorrent";
+    repo = "luwen";
+    tag = "v${version}";
+    hash = "sha256-eQpKEeuy0mVrmu8ssAOWBcXi7zutStu+RbZOEF/IJ98=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit src;
+    hash = "sha256-INzF8ORkrmPQMJbGSNm5QkfMOgE+HJ3taU1EZ9i+HJg=";
+  };
+
+  sourceRoot = "${src.name}/crates/${pname}";
+
+  prePatch = ''
+    chmod -R u+w ../../
+    cd ../../
+  '';
+
+  postPatch = ''
+    cd ../$sourceRoot
+    cp --no-preserve=ownership,mode ../../Cargo.lock .
+  '';
+
+  nativeBuildInputs = with rustPlatform; [
+    cargoSetupHook
+    maturinBuildHook
+    protobuf_30
+  ];
+
+  build-system = [ maturin ];
+
+  meta = {
+    description = "Tenstorrent system interface library";
+    homepage = "https://github.com/tenstorrent/luwen";
+    maintainers = with lib.maintainers; [ RossComputerGuy ];
+    license = with lib.licenses; [ asl20 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 075037751fe6..4b8d592316a9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13240,6 +13240,8 @@ self: super: with self; {
 
   pylutron-caseta = callPackage ../development/python-modules/pylutron-caseta { };
 
+  pyluwen = callPackage ../development/python-modules/pyluwen { };
+
   pylxd = callPackage ../development/python-modules/pylxd { };
 
   pylyrics = callPackage ../development/python-modules/pylyrics { };
