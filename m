From: "Daniel Flanagan" <daniel@lyte.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jinja-lsp: init at 0.1.81
Date: Tue, 10 Sep 2024 19:09:11 +0000
Message-ID: <341074.patch.de35bdd7aaf6@nixpkgs.nixlore.dev>
In-Reply-To: <341074@nixpkgs.nixlore.dev>
References: <341074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341074/commits/de35bdd7aaf6da7a4b6b623e3b314cb96a03f873
X-GitHub-Login: lytedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix       |  7 +++++++
 pkgs/by-name/ji/jinja-lsp/package.nix | 26 ++++++++++++++++++++++++++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/ji/jinja-lsp/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index dd9b75ff8584..c932829fa361 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12334,6 +12334,13 @@
     githubId = 39707188;
     name = "Lynn Dong";
   };
+  lytedev = {
+    email = "daniel+nixpkgs@gmail.com";
+    github = "lytedev";
+    githubId = 508402;
+    name = "Daniel Flanagan";
+    keys = [ { fingerprint = "823E B345 6C62 D193 8904  2027 5B20 20A0 F992 1EF4"; } ];
+  };
   m00wl = {
     name = "Moritz Lumme";
     email = "moritz.lumme@gmail.com";
diff --git a/pkgs/by-name/ji/jinja-lsp/package.nix b/pkgs/by-name/ji/jinja-lsp/package.nix
new file mode 100644
index 000000000000..47366ba19fba
--- /dev/null
+++ b/pkgs/by-name/ji/jinja-lsp/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  rustPlatform,
+  fetchCrate,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "jinja-lsp";
+  version = "0.1.81";
+
+  src = fetchCrate {
+    inherit version;
+    crateName = "jinja-lsp";
+    hash = "sha256-2xXztfLpE7ikE7ICUZVp//6tt9K0ILRFOmFLyH7DLsQ=";
+  };
+
+  cargoHash = "sha256-vMoDbUDImDp+DPjS0rfJD9hYUa79bKsDUyAhAZvEyxA=";
+
+  meta = with lib; {
+    description = "jinja-lsp enhances minijinja development experience by providing Helix/Nvim users with advanced features such as autocomplete, syntax highlighting, hover, goto definition, code actions and linting.";
+    homepage = "https://github.com/uros-5/jinja-lsp";
+    changelog = "https://github.com/uros-5/jinja-lsp/releases";
+    license = licenses.mit;
+    maintainers = with maintainers; [ lytedev ];
+    mainProgram = "jinja-lsp";
+  };
+}
