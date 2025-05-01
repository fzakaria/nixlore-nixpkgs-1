From: "Kaden Frisk" <fufferpish@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustHelloWorld: init at 0.1.0
Date: Thu, 01 May 2025 08:34:28 +0000
Message-ID: <403246.patch.c6df874c6037@nixpkgs.nixlore.dev>
In-Reply-To: <403246@nixpkgs.nixlore.dev>
References: <403246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403246/commits/c6df874c6037aec408cc624ea7a347d32a81963b
X-GitHub-Login: ofluffydev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/rust-hello-world/default.nix | 23 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/tools/misc/rust-hello-world/default.nix

diff --git a/pkgs/tools/misc/rust-hello-world/default.nix b/pkgs/tools/misc/rust-hello-world/default.nix
new file mode 100644
index 000000000000..9f2d5dd375f1
--- /dev/null
+++ b/pkgs/tools/misc/rust-hello-world/default.nix
@@ -0,0 +1,23 @@
+{ lib, rustPlatform, fetchgit }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "rustHelloWorld";
+  version = "0.1.0";
+
+  src = fetchgit {
+    url = "https://codeberg.org/Hypernova/rust-hello-world.git";
+    rev = "d16d8c4eb24d6fb396973706e2bda0e7251debad";
+    hash = "sha256-QRlPCqqvr3rsoBeUmJ+9Jwbo4lzKR9NbleEgMniXpVs=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-85vDANDbjgG15DVnZI6kGfl30FWLruo7r/a4maO4ZFY=";
+
+  meta = with lib; {
+    description = "A minimal Rust hello world binary";
+    homepage = "https://codeberg.org/Hypernova/rust-hello-world";
+    license = licenses.mit;
+    maintainers = with maintainers; [];
+    mainProgram = "rust-hello-world";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d42e271fc30f..86faeb4b62ee 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12176,6 +12176,8 @@ with pkgs;
 
   rust-hypervisor-firmware = callPackage ../applications/virtualization/rust-hypervisor-firmware { };
 
+  rustHelloWorld = callPackage ../tools/misc/rust-hello-world { };
+
   OVMF = callPackage ../applications/virtualization/OVMF {
     inherit (python3Packages) pexpect;
   };
