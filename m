From: "Oskar Manhart" <52569953+oskardotglobal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tombl: init at 0.2.3
Date: Thu, 30 Jan 2025 16:48:38 +0000
Message-ID: <378056.patch.60d17e0b5b17@nixpkgs.nixlore.dev>
In-Reply-To: <378056@nixpkgs.nixlore.dev>
References: <378056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378056/commits/60d17e0b5b17afd1d22b44b3cb0538b76f69bd5e
X-GitHub-Login: oskardotglobal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tombl/package.nix | 36 +++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/to/tombl/package.nix

diff --git a/pkgs/by-name/to/tombl/package.nix b/pkgs/by-name/to/tombl/package.nix
new file mode 100644
index 000000000000..d4dba7abdf4f
--- /dev/null
+++ b/pkgs/by-name/to/tombl/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  nix-update-script,
+  versionCheckHook,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "tombl";
+  version = "0.2.3";
+
+  src = fetchFromGitHub {
+    owner = "snyball";
+    repo = "tombl";
+    tag = "v${version}";
+    hash = "sha256-XHvAgJ8/+ZkBxwZpMgaDchr0hBa1FXAd/j1+HH9N6qw=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-A3zdDzmwX2gdTLLWnUGeiqY1R5PBKZRmEHdIi1Uveaw=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Easily query TOML files from bash";
+    homepage = "https://github.com/snyball/tombl";
+    changelog = "https://github.com/snyball/tombl/releases/tag/v${version}";
+    mainProgram = "tombl";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ oskardotglobal ];
+  };
+}
