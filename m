From: "wilhelmines" <mail@aesz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] versatiles: init at v0.12.9 Added wilhelmines as maintainer
Date: Mon, 21 Oct 2024 14:25:15 +0000
Message-ID: <350252.patch.0fcccb3a30c7@nixpkgs.nixlore.dev>
In-Reply-To: <350252@nixpkgs.nixlore.dev>
References: <350252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350252/commits/0fcccb3a30c738ae943de2cbb9f68e6bd0416233
X-GitHub-Login: wilhelmines
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix        |  6 ++++
 maintainers/team-list.nix              |  1 +
 pkgs/by-name/ve/versatiles/package.nix | 41 ++++++++++++++++++++++++++
 3 files changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/ve/versatiles/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ba6458af23e0..45fdc1e26f22 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -23072,6 +23072,12 @@
     githubId = 1215623;
     keys = [ { fingerprint = "DA03 D6C6 3F58 E796 AD26  E99B 366A 2940 479A 06FC"; } ];
   };
+  wilhelmines = {
+    email = "mail@aesz.org";
+    name = "Ronja Schwarz";
+    github = "wilhelmines";
+    githubId = 71409721;
+  };
   willbush = {
     email = "git@willbush.dev";
     matrix = "@willbush:matrix.org";
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 1821660a506d..23923fede850 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -383,6 +383,7 @@ with lib.maintainers;
       nh2
       nialov
       sikmir
+      wilhelmines
       willcohen
     ];
     githubTeams = [ "geospatial" ];
diff --git a/pkgs/by-name/ve/versatiles/package.nix b/pkgs/by-name/ve/versatiles/package.nix
new file mode 100644
index 000000000000..a6673d889169
--- /dev/null
+++ b/pkgs/by-name/ve/versatiles/package.nix
@@ -0,0 +1,41 @@
+{ lib, fetchFromGitHub, rustPlatform
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "versatiles";
+  version = "0.12.9"; # When updating: Replace with current version
+
+  src = fetchFromGitHub {
+    owner = "versatiles-org";
+    repo = "versatiles-rs";
+    rev = "a1896bc1e639ec46bd00f89bffaba9181614515a"; # When updating: Replace with long commit hash of new version
+    hash = "sha256-oyTsL+oqpYxIlG7C7yS94TY8c8v15NbQ/U3fJdEEVDQ=" ; # When updating: Use `lib.fakeHash` for recomputing the hash once. Run: 'nix-build -A versatiles'. Swap with new hash and proceed.
+  };
+
+  cargoHash = "sha256-SeTDfxoIVTWXI1miolHthIhgBWDtFtPEMWGjmFl/f4o=" ; # When updating: Same as above
+
+  checkFlags = [
+    # Skip tests that require network access
+    "--skip tools::convert::tests::test_remote1"
+    "--skip tools::convert::tests::test_remote2"
+    "--skip tools::probe::tests::test_remote"
+    "--skip tools::serve::tests::test_remote"
+    "--skip utils::io::data_reader_http"
+    "--skip utils::io::data_reader_http::tests::read_range_git"
+    "--skip utils::io::data_reader_http::tests::read_range_googleapis"
+   ];
+
+  meta = with lib; {
+      description = "VersaTiles - A toolbox for converting, checking and serving map tiles in various formats.";
+      longDescription = ''
+        VersaTiles is a Rust-based project designed for processing and serving tile data efficiently.
+        It supports multiple tile formats and offers various functionalities for handling tile data.
+      '';
+      homepage = "https://versatiles.org/";
+      downloadPage = "https://github.com/versatiles-org/versatiles-rs";
+      license = licenses.mit;
+      maintainers = with maintainers;[ wilhelmines ];
+      mainProgram = "versatiles";
+      platforms = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" "x86_64-windows" ];
+    };
+}
