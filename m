From: "Sumner Evans" <me@sumnerevans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meowlnir: init at 0.2.0
Date: Mon, 03 Mar 2025 19:30:42 +0000
Message-ID: <386813.patch.0649f7a9cccc@nixpkgs.nixlore.dev>
In-Reply-To: <386813@nixpkgs.nixlore.dev>
References: <386813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386813/commits/0649f7a9cccc2943ae0b476d8da3e19efff6bc63
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/maunium/meowlnir/releases/tag/v0.2.0
Signed-off-by: Sumner Evans <me@sumnerevans.com>
---
 pkgs/by-name/me/meowlnir/package.nix | 39 ++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/me/meowlnir/package.nix

diff --git a/pkgs/by-name/me/meowlnir/package.nix b/pkgs/by-name/me/meowlnir/package.nix
new file mode 100644
index 000000000000..505f65621dfe
--- /dev/null
+++ b/pkgs/by-name/me/meowlnir/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  olm,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule rec {
+  pname = "meowlnir";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "maunium";
+    repo = "meowlnir";
+    tag = "v${version}";
+    hash = "sha256-Fzi9KI6bPrmKMku176rAnLpfVcAjYlKUQ8MiSQB9hpU=";
+  };
+
+  buildInputs = [ olm ];
+
+  vendorHash = "sha256-G1+KDssamPRFlGs/moBk0qJDT/IctiKgnM+mVfCDMwg=";
+
+  doCheck = true;
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = [ "--version" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    homepage = "https://github.com/maunium/meowlnir";
+    description = "Opinionated Matrix moderation bot";
+    license = licenses.agpl3Plus;
+    maintainers = with maintainers; [ sumnerevans ];
+    mainProgram = "meowlnir";
+  };
+}
