From: "Mohamed Laradji" <mlaradji@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.ipv8-rust-tunnels: init at 0.1.33
Date: Sun, 09 Mar 2025 00:56:11 +0000
Message-ID: <388333.patch.148297d33225@nixpkgs.nixlore.dev>
In-Reply-To: <388333@nixpkgs.nixlore.dev>
References: <388333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388333/commits/148297d3322537d0c7ac54d944af8b1f3fce6057
X-GitHub-Login: mlaradji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ipv8-rust-tunnels/default.nix             | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/ipv8-rust-tunnels/default.nix

diff --git a/pkgs/development/python-modules/ipv8-rust-tunnels/default.nix b/pkgs/development/python-modules/ipv8-rust-tunnels/default.nix
new file mode 100644
index 000000000000..657d58c7cc4d
--- /dev/null
+++ b/pkgs/development/python-modules/ipv8-rust-tunnels/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  rustPlatform,
+  fetchPypi,
+  buildPythonPackage,
+}:
+
+buildPythonPackage rec {
+  pname = "ipv8-rust-tunnels";
+  version = "0.1.33";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit version;
+    pname = "ipv8_rust_tunnels";
+    hash = "sha256-LwQL/u+h6mwCo207OxSk9YKxuLuxXQhh07rSWrNFh7w=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit pname version src;
+    hash = "sha256-NwYLez9NFgS0GBXrcNrKJKV+s4HIHM8jHXfmkgya03M=";
+  };
+
+  nativeBuildInputs = with rustPlatform; [
+    cargoSetupHook
+    maturinBuildHook
+  ];
+
+  meta = with lib; {
+    description = "A set of performance enhancements to the TunnelCommunity, the anonymization layer used in IPv8 and Tribler";
+    homepage = "https://github.com/Tribler/ipv8-rust-tunnels";
+    license = licenses.lgpl3Only;
+    maintainers = with maintainers; [ mlaradji ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cb1701b3f7d8..3d743f3ab6b1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7153,6 +7153,8 @@ self: super: with self; {
 
   iptools = callPackage ../development/python-modules/iptools { };
 
+  ipv8-rust-tunnels = callPackage ../development/python-modules/ipv8-rust-tunnels { };
+
   ipwhl = callPackage ../development/python-modules/ipwhl { };
 
   ipwhois = callPackage ../development/python-modules/ipwhois { };
