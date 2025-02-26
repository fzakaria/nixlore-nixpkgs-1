From: "kpbaks" <kristoffer.pbs@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] simple-completion-language-server: init at version 0-unstable-2025-01-31
Date: Wed, 26 Feb 2025 15:29:38 +0000
Message-ID: <385277.patch.7660fca7e3c9@nixpkgs.nixlore.dev>
In-Reply-To: <385277@nixpkgs.nixlore.dev>
References: <385277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385277/commits/7660fca7e3c9782120b599742b5a8c1b8f77e8d7
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/si/simple-completion-language-server/package.nix

diff --git a/pkgs/by-name/si/simple-completion-language-server/package.nix b/pkgs/by-name/si/simple-completion-language-server/package.nix
new file mode 100644
index 000000000000..34cd78cf894d
--- /dev/null
+++ b/pkgs/by-name/si/simple-completion-language-server/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  withCitation ? true,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "simple-completion-language-server";
+  version = "0-unstable-2025-01-31";
+
+  src = fetchFromGitHub {
+    owner = "estin";
+    repo = "simple-completion-language-server";
+    rev = "f6ab8e8374d046e5c6ff36cc9804dfc708b56c02";
+    hash = "sha256-ot2h85cn2ID7GAOSJvIeKcC3uUYzS3TWQ4Ql6MzPG50=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-L0Xa+B5hMkVKdOD0YAyGErbgAY68CHzzeP0CLew0BMs=";
+
+  buildFeatures = lib.optional withCitation [ "citation" ];
+
+  meta = {
+    description = "Language server to enable word completion and snippets for Helix editor";
+    homepage = "https://github.com/estin/simple-completion-language-server";
+    license = [ lib.licenses.mit ];
+    maintainers = [ lib.maintainers.kpbaks ];
+    mainProgram = "simple-completion-language-server";
+    platforms = lib.platforms.all;
+  };
+}
