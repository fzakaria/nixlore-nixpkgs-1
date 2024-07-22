From: "Axel Karjalainen" <axel@axka.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] otadump: init at 0.1.2
Date: Mon, 22 Jul 2024 10:58:03 +0000
Message-ID: <329129.patch.9bdb97c052d5@nixpkgs.nixlore.dev>
In-Reply-To: <329129@nixpkgs.nixlore.dev>
References: <329129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329129/commits/9bdb97c052d5d51a05b05081e9eb249131fab809
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ot/otadump/no-static.patch | 13 ++++++++
 pkgs/by-name/ot/otadump/package.nix     | 41 +++++++++++++++++++++++++
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/ot/otadump/no-static.patch
 create mode 100644 pkgs/by-name/ot/otadump/package.nix

diff --git a/pkgs/by-name/ot/otadump/no-static.patch b/pkgs/by-name/ot/otadump/no-static.patch
new file mode 100644
index 000000000000..f9ba98be1c33
--- /dev/null
+++ b/pkgs/by-name/ot/otadump/no-static.patch
@@ -0,0 +1,13 @@
+diff --git a/Cargo.toml b/Cargo.toml
+index 65be773..3499dee 100644
+--- a/Cargo.toml
++++ b/Cargo.toml
+@@ -30,7 +30,7 @@ nom = "7.1.3"
+ nom-derive = "0.10.1"
+ prost = "0.11.8"
+ rayon = "1.7.0"
+-rust-lzma = { version = "0.6.0", features = ["static"] }
++rust-lzma = "0.6.0"
+ sha2 = "0.10.6"
+ sync-unsafe-cell = "0.1.0"
+ tempfile = "3.6.0"
diff --git a/pkgs/by-name/ot/otadump/package.nix b/pkgs/by-name/ot/otadump/package.nix
new file mode 100644
index 000000000000..2567cf28ee8a
--- /dev/null
+++ b/pkgs/by-name/ot/otadump/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  protobuf,
+  xz,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "otadump";
+  version = "0.1.2";
+
+  src = fetchFromGitHub {
+    owner = "crazystylus";
+    repo = "otadump";
+    rev = version;
+    hash = "sha256-4zPVcTU+0otV4EPQi80uSRkpRo9XzI0V3Kr17ugXX2U=";
+  };
+
+  patches = [ ./no-static.patch ];
+
+  nativeBuildInputs = [
+    pkg-config
+    protobuf
+  ];
+
+  buildInputs = [ xz ];
+
+  doCheck = false; # There are no tests
+
+  cargoHash = "sha256-lTzEgy9mevkmefvTZT9hEBHN5I+kXVqTev5+sy/JoaE=";
+
+  meta = {
+    description = "Command-line tool to extract partitions from Android OTA files";
+    homepage = "https://github.com/crazystylus/otadump";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.axka ];
+    mainProgram = "otadump";
+  };
+}
