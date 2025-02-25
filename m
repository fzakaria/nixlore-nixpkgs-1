From: "Kent Smith" <kentsmith@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rails-new: init at 0.5.0
Date: Tue, 25 Feb 2025 00:56:23 +0000
Message-ID: <384913.patch.50696930b4ba@nixpkgs.nixlore.dev>
In-Reply-To: <384913@nixpkgs.nixlore.dev>
References: <384913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384913/commits/50696930b4bab85bd91b286d4e9baf84a4ce1af6
X-GitHub-Login: coat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rails-new/package.nix | 36 +++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ra/rails-new/package.nix

diff --git a/pkgs/by-name/ra/rails-new/package.nix b/pkgs/by-name/ra/rails-new/package.nix
new file mode 100644
index 000000000000..8cae1865bdf5
--- /dev/null
+++ b/pkgs/by-name/ra/rails-new/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  nix-update-script,
+  versionCheckHook,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "rails-new";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "rails";
+    repo = "rails-new";
+    tag = "v${version}";
+    hash = "sha256-7hEdLu9Koi2K2EFIl530yA+BGZmATFCcBMe3htYb0rs=";
+  };
+
+  useFetchCargoVendor = true;
+
+  cargoHash = "sha256-FrndtE9hjP1WswfOYJM4LW1UsE8S9QXthYO7P3nzs2I=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Generate new Rails applications without having to install Ruby";
+    homepage = "https://github.com/rails/rails-new";
+    license = lib.licenses.mit;
+    mainProgram = "rails-new";
+    maintainers = with lib.maintainers; [ coat ];
+  };
+}
