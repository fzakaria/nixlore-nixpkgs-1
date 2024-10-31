From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cargo-deb: move to by-name
Date: Thu, 31 Oct 2024 13:05:51 +0000
Message-ID: <352600.patch.542623faeabe@nixpkgs.nixlore.dev>
In-Reply-To: <352600@nixpkgs.nixlore.dev>
References: <352600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352600/commits/542623faeabe0d8db0de225a6badcf64ca93d963
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-deb/package.nix         | 43 +++++++++++++++++++
 .../tools/rust/cargo-deb/default.nix          | 43 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 43 insertions(+), 44 deletions(-)
 create mode 100644 pkgs/by-name/ca/cargo-deb/package.nix
 delete mode 100644 pkgs/development/tools/rust/cargo-deb/default.nix

diff --git a/pkgs/by-name/ca/cargo-deb/package.nix b/pkgs/by-name/ca/cargo-deb/package.nix
new file mode 100644
index 000000000000..1b3180e33813
--- /dev/null
+++ b/pkgs/by-name/ca/cargo-deb/package.nix
@@ -0,0 +1,43 @@
+{ lib
+, rustPlatform
+, fetchFromGitHub
+, makeWrapper
+, dpkg
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "cargo-deb";
+  version = "2.7.0";
+
+  src = fetchFromGitHub {
+    owner = "kornelski";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-ReXDrbFY2qY/0TUYD+EiP9Qa9KwMGb9iLL+tdfDLSpc=";
+  };
+
+  cargoHash = "sha256-yBMeiYWsb+D8WzWRDDi9JFZTFvQAQ7QUeGDb6yFelD8=";
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  # This is an FHS specific assert depending on glibc location
+  checkFlags = [
+    "--skip=dependencies::resolve_test"
+    "--skip=run_cargo_deb_command_on_example_dir_with_separate_debug_symbols"
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/cargo-deb \
+      --prefix PATH : ${lib.makeBinPath [ dpkg ]}
+  '';
+
+  meta = with lib; {
+    description = "Cargo subcommand that generates Debian packages from information in Cargo.toml";
+    mainProgram = "cargo-deb";
+    homepage = "https://github.com/kornelski/cargo-deb";
+    license = licenses.mit;
+    maintainers = with maintainers; [ Br1ght0ne matthiasbeyer ];
+  };
+}
diff --git a/pkgs/development/tools/rust/cargo-deb/default.nix b/pkgs/development/tools/rust/cargo-deb/default.nix
deleted file mode 100644
index 1b3180e33813..000000000000
--- a/pkgs/development/tools/rust/cargo-deb/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-, makeWrapper
-, dpkg
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "cargo-deb";
-  version = "2.7.0";
-
-  src = fetchFromGitHub {
-    owner = "kornelski";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-ReXDrbFY2qY/0TUYD+EiP9Qa9KwMGb9iLL+tdfDLSpc=";
-  };
-
-  cargoHash = "sha256-yBMeiYWsb+D8WzWRDDi9JFZTFvQAQ7QUeGDb6yFelD8=";
-
-  nativeBuildInputs = [
-    makeWrapper
-  ];
-
-  # This is an FHS specific assert depending on glibc location
-  checkFlags = [
-    "--skip=dependencies::resolve_test"
-    "--skip=run_cargo_deb_command_on_example_dir_with_separate_debug_symbols"
-  ];
-
-  postInstall = ''
-    wrapProgram $out/bin/cargo-deb \
-      --prefix PATH : ${lib.makeBinPath [ dpkg ]}
-  '';
-
-  meta = with lib; {
-    description = "Cargo subcommand that generates Debian packages from information in Cargo.toml";
-    mainProgram = "cargo-deb";
-    homepage = "https://github.com/kornelski/cargo-deb";
-    license = licenses.mit;
-    maintainers = with maintainers; [ Br1ght0ne matthiasbeyer ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e62ac36a9367..68f4cd8628cb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15482,7 +15482,6 @@ with pkgs;
   cargo-deadlinks = callPackage ../development/tools/rust/cargo-deadlinks {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
-  cargo-deb = callPackage ../development/tools/rust/cargo-deb { };
   cargo-docset = callPackage ../development/tools/rust/cargo-docset { };
   cargo-duplicates = callPackage ../development/tools/rust/cargo-duplicates { };
   cargo-edit = callPackage ../development/tools/rust/cargo-edit {
