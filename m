From: "almini" <almin.iriskic@student.tugraz.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluer-tools: init at 0.17.2
Date: Fri, 20 Sep 2024 08:20:17 +0000
Message-ID: <343206.patch.0c4fe9bcb68f@nixpkgs.nixlore.dev>
In-Reply-To: <343206@nixpkgs.nixlore.dev>
References: <343206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343206/commits/0c4fe9bcb68f4a84f1537333389f565b124042a2
X-GitHub-Login: almini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bluer-tools/package.nix | 35 +++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/bl/bluer-tools/package.nix

diff --git a/pkgs/by-name/bl/bluer-tools/package.nix b/pkgs/by-name/bl/bluer-tools/package.nix
new file mode 100644
index 000000000000..3beefe6911be
--- /dev/null
+++ b/pkgs/by-name/bl/bluer-tools/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  rustPlatform,
+  fetchCrate,
+  dbus,
+  pkg-config,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "bluer-tools";
+  version = "0.17.2";
+
+  src = fetchCrate {
+    inherit pname version;
+    hash = "sha256-ExsAXxFqScc4GSBc4claLKzcdgPn47mn310KcgkFVCo=";
+  };
+
+  cargoHash = "sha256-LW/0+ZqQ7MksyYzmySv3f7F6EYuFLfq9ebl5TYHfjFQ=";
+
+  buildInputs = [
+    dbus
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  meta = {
+    description = "A swiss army knife for GATT services, L2CAP and RFCOMM sockets on Linux";
+    homepage = "https://github.com/bluez/bluer";
+    license = lib.licenses.bsd2;
+    maintainers = [ ];
+    platforms = lib.platforms.linux;
+  };
+}
