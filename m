From: "ob7" <dev@ob7.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tenere: init at 0.11.2 (#363556)
Date: Thu, 12 Dec 2024 11:55:33 +0000
Message-ID: <364563.patch.905dd84e1f22@nixpkgs.nixlore.dev>
In-Reply-To: <364563@nixpkgs.nixlore.dev>
References: <364563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364563/commits/905dd84e1f22a8ca45cc25bc58fd07227ff1c550
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* maintainers: add ob7

* tenere: init at 0.11.2-0f3181a

Terminal interface for large language models (LLMs). Adds a new package
that provides a TUI for interacting with LLM services like Ollama.

https://github.com/pythops/tenere
(cherry picked from commit 0fc40be15941fe3ac1d01e379b61907d8770fede)
---
 maintainers/maintainer-list.nix    |  7 +++++++
 pkgs/by-name/te/tenere/package.nix | 26 ++++++++++++++++++++++++++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/te/tenere/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9607e1a9c2e2..6a4493598f47 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14624,6 +14624,13 @@
     github = "oaksoaj";
     githubId = 103952141;
   };
+  ob7 = {
+    name = "ob7";
+    email = "dev@ob7.us";
+    github = "ob7";
+    githubId = 6877929;
+    keys = [ { fingerprint = "5C1C 0251 FA85 8C62 0E96  7AC5 2766 5625 0571 34E4"; } ];
+  };
   obadz = {
     email = "obadz-nixos@obadz.com";
     github = "obadz";
diff --git a/pkgs/by-name/te/tenere/package.nix b/pkgs/by-name/te/tenere/package.nix
new file mode 100644
index 000000000000..fd2a56b74331
--- /dev/null
+++ b/pkgs/by-name/te/tenere/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "tenere";
+  version = "0.11.2-unstable-2024-12-05";
+  src = fetchFromGitHub {
+    owner = "pythops";
+    repo = "tenere";
+    rev = "0f3181ab23066aa69aa4fec387a7e16578078179";
+    hash = "sha256-HKPCX0bmXkB3LwvgE1li3dlWTgpW5CXuWZNq3mFY6FY=";
+  };
+  cargoHash = "sha256-u6QCs3RaLeRoVfhRzUG7wwx7kd0O3KyiC5vhZ3mE7UM=";
+
+  requiredSystemFeatures = [ "big-parallel" ]; # for fat LTO from upstream
+
+  meta = {
+    description = "Terminal interface for large language models (LLMs)";
+    homepage = "https://github.com/pythops/tenere";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ ob7 ];
+    mainProgram = "tenere";
+  };
+}
