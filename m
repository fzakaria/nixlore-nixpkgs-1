From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] passepartui: init at 0.1.4
Date: Sun, 24 Nov 2024 03:48:38 +0000
Message-ID: <358615.patch.b73682ca0c56@nixpkgs.nixlore.dev>
In-Reply-To: <358615@nixpkgs.nixlore.dev>
References: <358615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358615/commits/b73682ca0c5688ab0a07dc0d943ba829d10d3d39
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6ead5e70c05489eef42e3edc6770ef553a386b33)
---
 pkgs/by-name/pa/passepartui/package.nix | 33 +++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/pa/passepartui/package.nix

diff --git a/pkgs/by-name/pa/passepartui/package.nix b/pkgs/by-name/pa/passepartui/package.nix
new file mode 100644
index 000000000000..82b0ea62d81f
--- /dev/null
+++ b/pkgs/by-name/pa/passepartui/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "passepartui";
+  version = "0.1.4";
+
+  src = fetchFromGitHub {
+    owner = "kardwen";
+    repo = "passepartui";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-ydX+Rjpfhi0K6f8pzjqWGF0O22gBco6Iot8fXSFNG5c=";
+  };
+
+  cargoHash = "sha256-/lgEQ6PmHagt8TlGUV2A95MbV8IQzUwyQ/UkoaGIVHE=";
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "TUI for pass, the standard unix password manager";
+    homepage = "https://github.com/kardwen/passepartui";
+    changelog = "https://github.com/kardwen/passepartui/releases/tag/v${version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ getchoo ];
+    mainProgram = "passepartui";
+  };
+}
