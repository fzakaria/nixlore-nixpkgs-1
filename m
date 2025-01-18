From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tooling-language-server: init at 0.4.2
Date: Sat, 18 Jan 2025 11:53:53 +0000
Message-ID: <374787.patch.16a6d2d8bea7@nixpkgs.nixlore.dev>
In-Reply-To: <374787@nixpkgs.nixlore.dev>
References: <374787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374787/commits/16a6d2d8bea72e28aad10e360ed71e6081254edf
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../to/tooling-language-server/package.nix    | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/to/tooling-language-server/package.nix

diff --git a/pkgs/by-name/to/tooling-language-server/package.nix b/pkgs/by-name/to/tooling-language-server/package.nix
new file mode 100644
index 000000000000..3a90b7ea2433
--- /dev/null
+++ b/pkgs/by-name/to/tooling-language-server/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "tooling-language-server";
+  version = "0.4.2";
+
+  src = fetchFromGitHub {
+    owner = "filiptibell";
+    repo = "tooling-language-server";
+    tag = "v${version}";
+    hash = "sha256-4jwL2XD4bK3QnsQ/nOLySjp6e5nGB8jUOf6reYzNrAc=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-L7LfnF9C6JNjY9pGJb0uuj38H9KI3vkkvtx7QCB1GO0=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = [ "--version" ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Language server for tools and package managers";
+    homepage = "https://github.com/filiptibell/tooling-language-server";
+    changelog = "https://github.com/filiptibell/tooling-language-server/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ niklaskorz ];
+    mainProgram = "tooling-language-server";
+  };
+}
