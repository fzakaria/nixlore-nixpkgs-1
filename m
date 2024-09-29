From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bcachefs-fstab-generator: init
Date: Sun, 29 Sep 2024 00:39:42 +0000
Message-ID: <345207.patch.4dac46c67d4e@nixpkgs.nixlore.dev>
In-Reply-To: <345207@nixpkgs.nixlore.dev>
References: <345207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345207/commits/4dac46c67d4e296282228e6ee047d26ba764637d
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bc/bcachefs-fstab-generator/package.nix   | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 pkgs/by-name/bc/bcachefs-fstab-generator/package.nix

diff --git a/pkgs/by-name/bc/bcachefs-fstab-generator/package.nix b/pkgs/by-name/bc/bcachefs-fstab-generator/package.nix
new file mode 100644
index 000000000000..d2a4d0fc093e
--- /dev/null
+++ b/pkgs/by-name/bc/bcachefs-fstab-generator/package.nix
@@ -0,0 +1,24 @@
+{
+  rustPlatform,
+  pkg-config,
+  systemd,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "bcachefs-fstab-generator";
+  version = "0.1.0-unstable-2024-11-02";
+
+  src = fetchFromGitHub {
+    owner = "ElvishJerricco";
+    repo = "bcachefs-fstab-generator";
+    rev = "c98b7dd19a1ffda0e3137e417822e3d79e208f5f";
+    hash = "sha256-WeZZ96fq9aQ+OMfpj5yqk2X+qthLJGgITg9cV7VOD7o=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-W9p8EEluU0+BSz3zR1LuQ6IgVYaZtuaIfpM4BDRH0WM=";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ systemd ];
+}
