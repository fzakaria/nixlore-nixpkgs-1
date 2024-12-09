From: "ob7" <dev@ob7.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tenere: init at 0.11.2-0f3181a
Date: Mon, 09 Dec 2024 12:39:46 +0000
Message-ID: <363556.patch.f6e3bac0a018@nixpkgs.nixlore.dev>
In-Reply-To: <363556@nixpkgs.nixlore.dev>
References: <363556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363556/commits/f6e3bac0a018c172d103eadeb0c49acca70c7ec6
X-GitHub-Login: ob7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Terminal interface for large language models (LLMs). Adds a new package
that provides a TUI for interacting with LLM services like Ollama.

https://github.com/pythops/tenere
---
 maintainers/maintainer-list.nix    |  2 +-
 pkgs/by-name/te/tenere/package.nix | 26 ++++++++++++++++++++++++++
 2 files changed, 27 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/te/tenere/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 2e17e35df491..d71e4b77c0af 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16336,7 +16336,7 @@
     email = "dev@ob7.us";
     github = "ob7";
     githubId = 6877929;
-    keys = [{ fingerprint = "5C1C 0251 FA85 8C62 0E96  7AC5 2766 5625 0571 34E4"; }];
+    keys = [ { fingerprint = "5C1C 0251 FA85 8C62 0E96  7AC5 2766 5625 0571 34E4"; } ];
   };
   obadz = {
     email = "obadz-nixos@obadz.com";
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
