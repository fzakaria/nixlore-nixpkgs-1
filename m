From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] python3Packages.ruamel-yaml_0_17_21: init at 0.17.21
Date: Mon, 30 Jun 2025 18:35:21 +0000
Message-ID: <421313.patch.78df1ee0356c@nixpkgs.nixlore.dev>
In-Reply-To: <421313@nixpkgs.nixlore.dev>
References: <421313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421313/commits/78df1ee0356c6749bb15f181e829ded6a5769c8e
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ruamel-yaml/version_0_17_21.nix | 14 ++++++++++++++
 pkgs/top-level/python-packages.nix                 |  4 ++++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/development/python-modules/ruamel-yaml/version_0_17_21.nix

diff --git a/pkgs/development/python-modules/ruamel-yaml/version_0_17_21.nix b/pkgs/development/python-modules/ruamel-yaml/version_0_17_21.nix
new file mode 100644
index 000000000000..8909d78c5546
--- /dev/null
+++ b/pkgs/development/python-modules/ruamel-yaml/version_0_17_21.nix
@@ -0,0 +1,14 @@
+{
+  ruamel-yaml,
+}:
+
+ruamel-yaml.overrideAttrs (prev: rec {
+  version = "0.17.21";
+
+  patches = [ ];
+
+  src = prev.src.overrideAttrs {
+    rev = version;
+    hash = "sha256-6PV0NyPQfd+4RBqoj5vJaOHShx+TJVHD2IamRinU0VU=";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 111031fcc16c..84480a3fb42f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15806,6 +15806,10 @@ self: super: with self; {
 
   ruamel-yaml-string = callPackage ../development/python-modules/ruamel-yaml-string { };
 
+  # There's a breaking change between 0.17.21 and 0.17.22
+  # Yes, really.
+  ruamel-yaml_0_17_21 = callPackage ../development/python-modules/ruamel-yaml/version_0_17_21.nix { };
+
   rubicon-objc = callPackage ../development/python-modules/rubicon-objc { };
 
   rubymarshal = callPackage ../development/python-modules/rubymarshal { };
