From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] switch-to-configuration-ng: run clippy in the check phase
Date: Tue, 10 Dec 2024 13:12:14 +0000
Message-ID: <363912.patch.2fff1179a513@nixpkgs.nixlore.dev>
In-Reply-To: <363912@nixpkgs.nixlore.dev>
References: <363912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363912/commits/2fff1179a513225d2555b6cebab679c37da624fa
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/switch-to-configuration-ng/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/package.nix b/pkgs/by-name/sw/switch-to-configuration-ng/package.nix
index 2bc473b2f093..e3ea53792406 100644
--- a/pkgs/by-name/sw/switch-to-configuration-ng/package.nix
+++ b/pkgs/by-name/sw/switch-to-configuration-ng/package.nix
@@ -1,5 +1,6 @@
 {
   buildPackages,
+  clippy,
   dbus,
   lib,
   pkg-config,
@@ -22,6 +23,15 @@ rustPlatform.buildRustPackage {
 
   env.SYSTEMD_DBUS_INTERFACE_DIR = "${buildPackages.systemd}/share/dbus-1/interfaces";
 
+  nativeCheckInputs = [
+    clippy
+  ];
+
+  preCheck = ''
+    echo "Running clippy..."
+    cargo clippy -- -Dwarnings
+  '';
+
   meta = {
     description = "NixOS switch-to-configuration program";
     mainProgram = "switch-to-configuration";
