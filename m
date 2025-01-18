From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] 3cpio: init at 0.8.0
Date: Sat, 18 Jan 2025 21:44:38 +0000
Message-ID: <374890.patch.6ff813985964@nixpkgs.nixlore.dev>
In-Reply-To: <374890@nixpkgs.nixlore.dev>
References: <374890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374890/commits/6ff8139859648a7e585b5b36d092f2c5470149ad
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_3/_3cpio/package.nix | 36 ++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/_3/_3cpio/package.nix

diff --git a/pkgs/by-name/_3/_3cpio/package.nix b/pkgs/by-name/_3/_3cpio/package.nix
new file mode 100644
index 000000000000..cd9020c80f60
--- /dev/null
+++ b/pkgs/by-name/_3/_3cpio/package.nix
@@ -0,0 +1,36 @@
+{
+  fetchFromGitHub,
+  lib,
+  lz4,
+  lzop,
+  nix-update-script,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "3cpio";
+  version = "0.8.0";
+
+  src = fetchFromGitHub {
+    owner = "bdrung";
+    repo = "3cpio";
+    tag = version;
+    hash = "sha256-1kdJSwe9v7ojdukj04/G/RDeEk0NVCXmiNoVaelqt4Y=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-axPghG1T5NZYzGRZBwtdBJ5tQh+h8/vep/EmL5ADCjE=";
+
+  # Tests attempt to access arbitrary filepaths
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Manage initrd cpio archives";
+    homepage = "https://github.com/bdrung/3cpio";
+    license = lib.licenses.isc;
+    maintainers = [ lib.maintainers.jmbaur ];
+    mainProgram = "3cpio";
+  };
+}
