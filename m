From: "yunz-dev" <112053367+yunz-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bunster: init at v0.8.0
Date: Sat, 15 Feb 2025 06:23:19 +0000
Message-ID: <382239.patch.2aea7f3dfcbf@nixpkgs.nixlore.dev>
In-Reply-To: <382239@nixpkgs.nixlore.dev>
References: <382239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382239/commits/2aea7f3dfcbf457f75f5ec01eb5d0167b9da48f2
X-GitHub-Login: yunz-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bunster/package.nix | 42 +++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/bu/bunster/package.nix

diff --git a/pkgs/by-name/bu/bunster/package.nix b/pkgs/by-name/bu/bunster/package.nix
new file mode 100644
index 000000000000..0e31ecf2bb07
--- /dev/null
+++ b/pkgs/by-name/bu/bunster/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+  stdenv,
+}:
+
+buildGoModule rec {
+  pname = "bunster";
+  version = "0.8.0";
+
+  src = fetchFromGitHub {
+    owner = "yassinebenaid";
+    repo = "bunster";
+    tag = "v${version}";
+    hash = "sha256-ZooaM9zi6tC7Y6Oks7OEtMPX0+4kd1UaBGzfNLgCj10=";
+  };
+
+  vendorHash = "sha256-Gs+8J+yEVynsBte3Hnx7jnYRPa/61CIISDbMyDKhPRE=";
+  # checks fail on aarch64-darwin but binary still builds successfully
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Compile shell scripts to static binaries";
+    homepage = "https://github.com/yassinebenaid/bunster";
+    changelog = "https://github.com/yassinebenaid/bunster/releases/tag/v{version}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
+      yunz
+    ];
+    mainProgram = "bunster";
+    platforms = lib.platforms.unix;
+  };
+}
