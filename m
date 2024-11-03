From: "Louis Thevenet" <louis.tvnt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] utpm: init at dev-0363e5
Date: Sun, 03 Nov 2024 11:00:52 +0000
Message-ID: <353341.patch.0b6453c28a14@nixpkgs.nixlore.dev>
In-Reply-To: <353341@nixpkgs.nixlore.dev>
References: <353341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353341/commits/0b6453c28a141362c23e03dd6f6bf59bfa1ec30d
X-GitHub-Login: louis-thevenet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ut/utpm/package.nix | 45 ++++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/ut/utpm/package.nix

diff --git a/pkgs/by-name/ut/utpm/package.nix b/pkgs/by-name/ut/utpm/package.nix
new file mode 100644
index 000000000000..b474203e5435
--- /dev/null
+++ b/pkgs/by-name/ut/utpm/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  openssl,
+  pkg-config,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "utpm";
+  version = "0-unstable-2024-12-17";
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-fqGxor2PgsQemnPNoZkgNUNc7yRg2eqHTLzJAVpt6+8=";
+
+  src = fetchFromGitHub {
+    owner = "Thumuss";
+    repo = pname;
+    rev = "6c2cabc8e7e696ea129f55aa7732a6be63bc2319";
+    hash = "sha256-uuET0BG2kBFEEWSSZ35h6+tnqTTjEHOP50GR3IkL+CE=";
+  };
+
+  env.OPENSSL_NO_VENDOR = 1;
+
+  buildInputs = [
+    openssl
+  ];
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  doCheck = false; # no tests
+
+  meta = {
+    description = "Package manager for typst";
+    longDescription = ''
+      UTPM is a package manager for local and remote packages. Create quickly
+      new projects and templates from a singular tool, and then publish it directly
+      to Typst!
+    '';
+    homepage = "https://github.com/Thumuss/utpm";
+    license = lib.licenses.mit;
+    mainProgram = "utpm";
+    maintainers = with lib.maintainers; [ louis-thevenet ];
+  };
+}
