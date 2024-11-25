From: "Bonus" <root@bonusplay.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mautrix-slack: init at 0.1.4
Date: Mon, 25 Nov 2024 00:49:53 +0000
Message-ID: <358856.patch.5837cd48c2d5@nixpkgs.nixlore.dev>
In-Reply-To: <358856@nixpkgs.nixlore.dev>
References: <358856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358856/commits/5837cd48c2d58c3da3507ae6c8e92af42a7393ad
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mautrix-slack/package.nix | 48 +++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/ma/mautrix-slack/package.nix

diff --git a/pkgs/by-name/ma/mautrix-slack/package.nix b/pkgs/by-name/ma/mautrix-slack/package.nix
new file mode 100644
index 000000000000..4dc71fdd9cd0
--- /dev/null
+++ b/pkgs/by-name/ma/mautrix-slack/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  olm,
+  nix-update-script,
+  versionCheckHook,
+  # This option enables the use of an experimental pure-Go implementation of
+  # the Olm protocol instead of libolm for end-to-end encryption. Using goolm
+  # is not recommended by the mautrix developers, but they are interested in
+  # people trying it out in non-production-critical environments and reporting
+  # any issues they run into.
+  withGoolm ? false,
+}:
+let
+  version = "0.1.4";
+in
+buildGoModule {
+  pname = "mautrix-slack";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "mautrix";
+    repo = "slack";
+    tag = "v${version}";
+    hash = "sha256-MDbWvbEY8+CrUL1SnjdJ4SqyOH/5gPsEQkLnTHyJdOo=";
+  };
+
+  vendorHash = "sha256-8U6ifMLRF7PJyG3hWKgBtj/noO/eCXXD60aeB4p2W54=";
+
+  buildInputs = lib.optional (!withGoolm) olm;
+  tags = lib.optional withGoolm "goolm";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = [ "--version" ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Matrix-Slack puppeting bridge";
+    homepage = "https://github.com/mautrix/slack";
+    changelog = "https://github.com/mautrix/slack/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ BonusPlay ];
+    mainProgram = "mautrix-slack";
+  };
+}
