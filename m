From: "bpavuk" <boulderobscura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] touche-driver: init at v0.1.2
Date: Tue, 25 Feb 2025 23:51:26 +0000
Message-ID: <385125.patch.e4017178521b@nixpkgs.nixlore.dev>
In-Reply-To: <385125@nixpkgs.nixlore.dev>
References: <385125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385125/commits/e4017178521b597c0086f3d717924a9b0e0c30c1
X-GitHub-Login: bpavuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/touche-driver/package.nix | 38 +++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/to/touche-driver/package.nix

diff --git a/pkgs/by-name/to/touche-driver/package.nix b/pkgs/by-name/to/touche-driver/package.nix
new file mode 100644
index 000000000000..90b3a820de58
--- /dev/null
+++ b/pkgs/by-name/to/touche-driver/package.nix
@@ -0,0 +1,38 @@
+{
+  rustPlatform,
+  lib,
+  fetchFromGitHub,
+  pkg-config,
+  systemd,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "touche-driver";
+  version = "0.1.2";
+
+  useFetchCargoVendor = true;
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+  buildInputs = [ systemd ];
+
+  src = fetchFromGitHub {
+    owner = "bpavuk";
+    repo = "touche-driver";
+    tag = "v${version}";
+    hash = "sha256-n/GL/xpgaGRng9q7dY/gL+bgGka8u2qdNaxi4vyhLjU=";
+  };
+
+  cargoHash = "sha256-0vdPueFl273Y5FkXRn4vFzvY9RO+di5Mbga7z68iepU=";
+
+  meta = {
+    description = "Turn your phone into a touchpad + graphics tablet with reaction of a fencer";
+    homepage = "https://github.com/bpavuk/touche-driver";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      bpavuk
+    ];
+    mainProgram = "touche-driver";
+    platforms = lib.platforms.linux;
+  };
+}
