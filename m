From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.torchtnt-nightly: init at 2024.8.1
Date: Sun, 02 Feb 2025 21:47:07 +0000
Message-ID: <378943.patch.e6e5d83e48c9@nixpkgs.nixlore.dev>
In-Reply-To: <378943@nixpkgs.nixlore.dev>
References: <378943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378943/commits/e6e5d83e48c9d541601d032654a0a4abcaae39cf
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/torchtnt-nightly/default.nix       | 11 +++++++++++
 pkgs/top-level/python-packages.nix                    |  2 ++
 2 files changed, 13 insertions(+)
 create mode 100644 pkgs/development/python-modules/torchtnt-nightly/default.nix

diff --git a/pkgs/development/python-modules/torchtnt-nightly/default.nix b/pkgs/development/python-modules/torchtnt-nightly/default.nix
new file mode 100644
index 000000000000..224295196096
--- /dev/null
+++ b/pkgs/development/python-modules/torchtnt-nightly/default.nix
@@ -0,0 +1,11 @@
+{ torchtnt, fetchPypi }:
+torchtnt.overridePythonAttrs rec {
+  pname = "torchtnt-nightly";
+  version = "2024.8.1";
+
+  src = fetchPypi {
+    pname = "torchtnt_nightly";
+    inherit version;
+    hash = "sha256-tRG0mvnMWGBlEUFu02ja2h549TBiIfeSMjwHMyaLZjw=";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e06c9c267787..240c9e16b4f9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16455,6 +16455,8 @@ self: super: with self; {
 
   torchtnt = callPackage ../development/python-modules/torchtnt { };
 
+  torchtnt-nightly = callPackage ../development/python-modules/torchtnt-nightly { };
+
   torchvision = callPackage ../development/python-modules/torchvision { };
 
   torchvision-bin = callPackage ../development/python-modules/torchvision/bin.nix {
