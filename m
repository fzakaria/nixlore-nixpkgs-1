From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] koto: init at 0.15.2
Date: Sat, 15 Feb 2025 14:55:50 +0000
Message-ID: <382328.patch.e168f650dbae@nixpkgs.nixlore.dev>
In-Reply-To: <382328@nixpkgs.nixlore.dev>
References: <382328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382328/commits/e168f650dbaef030e73d29a1103e710266431826
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/koto/package.nix | 44 ++++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/ko/koto/package.nix

diff --git a/pkgs/by-name/ko/koto/package.nix b/pkgs/by-name/ko/koto/package.nix
new file mode 100644
index 000000000000..2708409d2dec
--- /dev/null
+++ b/pkgs/by-name/ko/koto/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  yq,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "koto";
+  version = "0.15.2";
+
+  src = fetchFromGitHub {
+    owner = "koto-lang";
+    repo = "koto";
+    tag = "v${version}";
+    hash = "sha256-T8SjNeoTANAcT+uAdgzBRMK0LbC038cpKFoCFHgsp8k=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-kIjDY27ot1dN3L8TKaBEQWDzo7+QIFvhdmi1YN9TofI=";
+
+  postPatch = ''
+    ${lib.getExe' yq "tomlq"} -ti 'del(.bench)' crates/koto/Cargo.toml
+  '';
+
+  cargoBuildFlags = [ "--package=koto_cli" ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Simple, expressive, embeddable programming language";
+    homepage = "https://github.com/koto-lang/koto";
+    changelog = "https://github.com/koto-lang/koto/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ defelo ];
+    mainProgram = "koto";
+  };
+}
