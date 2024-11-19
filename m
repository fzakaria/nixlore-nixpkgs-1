From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] passepartui: init at 0.1.4
Date: Tue, 19 Nov 2024 05:38:49 +0000
Message-ID: <357156.patch.6ead5e70c054@nixpkgs.nixlore.dev>
In-Reply-To: <357156@nixpkgs.nixlore.dev>
References: <357156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357156/commits/6ead5e70c05489eef42e3edc6770ef553a386b33
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
