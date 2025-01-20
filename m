From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dhcpm: init at 0.2.3
Date: Mon, 20 Jan 2025 05:50:48 +0000
Message-ID: <375243.patch.d8e490f5af7a@nixpkgs.nixlore.dev>
In-Reply-To: <375243@nixpkgs.nixlore.dev>
References: <375243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375243/commits/d8e490f5af7a96de358830ae98433b0a69bbff8a
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dh/dhcpm/package.nix | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/dh/dhcpm/package.nix

diff --git a/pkgs/by-name/dh/dhcpm/package.nix b/pkgs/by-name/dh/dhcpm/package.nix
new file mode 100644
index 000000000000..d95eda1f899e
--- /dev/null
+++ b/pkgs/by-name/dh/dhcpm/package.nix
@@ -0,0 +1,31 @@
+{
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "dhcpm";
+  version = "0.2.3";
+
+  src = fetchFromGitHub {
+    owner = "leshow";
+    repo = "dhcpm";
+    tag = "v${version}";
+    hash = "sha256-vjKN9arR6Os3pgG89qmHt/0Ds5ToO38tLsQBay6VEIk=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-L6+/buzhYoLdFh7x8EmT37JyY5Pr7oFzyOGbhvgNvlw=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Dhcpm is a CLI tool for constructing & sending DHCP messages";
+    homepage = "https://github.com/leshow/dhcpm";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jmbaur ];
+    mainProgram = "dhcpm";
+  };
+}
