From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dpms-off: init at 0.2.1
Date: Sat, 15 Mar 2025 21:44:34 +0000
Message-ID: <390229.patch.007eb230fa8b@nixpkgs.nixlore.dev>
In-Reply-To: <390229@nixpkgs.nixlore.dev>
References: <390229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390229/commits/007eb230fa8b2600560bc239d06fd65cfc39cfe6
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dp/dpms-off/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/dp/dpms-off/package.nix

diff --git a/pkgs/by-name/dp/dpms-off/package.nix b/pkgs/by-name/dp/dpms-off/package.nix
new file mode 100644
index 000000000000..cdc64f0b3282
--- /dev/null
+++ b/pkgs/by-name/dp/dpms-off/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "dpms-off";
+  version = "0.2.1";
+
+  src = fetchFromGitHub {
+    owner = "lilydjwg";
+    repo = "dpms-off";
+    rev = "17c5600fdfcf3f5aeb7c85b649dc53e18565b21f";
+    hash = "sha256-fADydBO4XISt2n7vrkCuca8db9jtMVsUUvqYAqeVy60=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-wpX14e+J+n1it+1D6OD/AyDn+bOuSoJCEEWlmuZ7c0Y=";
+
+  meta = {
+    description = "Turn off monitors to save power (for Wayland)";
+    homepage = "https://github.com/lilydjwg/dpms-off";
+    license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.philiptaron ];
+    mainProgram = "dpms-off";
+  };
+}
