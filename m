From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvrh: init at 0.1.8
Date: Wed, 09 Oct 2024 13:16:23 +0000
Message-ID: <347486.patch.27e908d602a8@nixpkgs.nixlore.dev>
In-Reply-To: <347486@nixpkgs.nixlore.dev>
References: <347486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347486/commits/27e908d602a829d68813bf470b9e9c1238578d2b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nv/nvrh/package.nix | 58 ++++++++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/nv/nvrh/package.nix

diff --git a/pkgs/by-name/nv/nvrh/package.nix b/pkgs/by-name/nv/nvrh/package.nix
new file mode 100644
index 000000000000..e6260be6eaa5
--- /dev/null
+++ b/pkgs/by-name/nv/nvrh/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule rec {
+  pname = "nvrh";
+  version = "0.1.8";
+
+  src = fetchFromGitHub {
+    owner = "mikew";
+    repo = "nvrh";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-a/TFSS4PeZWEYph4B8qDr4BJPY4CnHafvw07t1ytofo=";
+  };
+
+  postPatch = ''
+    substituteInPlace go.mod \
+      --replace-fail "go 1.23.1" "go 1.22.7"
+  '';
+
+  preBuild = ''
+    cp manifest.json src/
+  '';
+
+  vendorHash = "sha256-Ao2BrB6fUOw2uFziQWNKeVTZtIeoW0MP7aLyuI1J3ng=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  postInstall = ''
+    mv $out/bin/src $out/bin/nvrh
+  '';
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = [ "--version" ];
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Aims to be similar to VSCode Remote, but for Neovim";
+    homepage = "https://github.com/mikew/nvrh";
+    changelog = "https://github.com/mikew/nvrh/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+    mainProgram = "nvrh";
+  };
+}
