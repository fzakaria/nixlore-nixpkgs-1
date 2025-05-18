From: "PAEPCKE, Michael" <git@paepcke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nerdlog: init at 1.7.2
Date: Sun, 18 May 2025 08:33:03 +0000
Message-ID: <408290.patch.3c29d959b3e9@nixpkgs.nixlore.dev>
In-Reply-To: <408290@nixpkgs.nixlore.dev>
References: <408290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408290/commits/3c29d959b3e9ce676308fe04f8792837dfc6b564
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nerdlog/package.nix | 53 +++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/ne/nerdlog/package.nix

diff --git a/pkgs/by-name/ne/nerdlog/package.nix b/pkgs/by-name/ne/nerdlog/package.nix
new file mode 100644
index 000000000000..a53d48180d7e
--- /dev/null
+++ b/pkgs/by-name/ne/nerdlog/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  writableTmpDirAsHomeHook,
+  versionCheckHook,
+}:
+buildGoModule (finalAttrs: {
+  pname = "nerdlog";
+  version = "1.7.2";
+
+  src = fetchFromGitHub {
+    owner = "dimonomid";
+    repo = "${finalAttrs.pname}";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5duKO5Ep++M+I8TXhtFpWydikzMC1AQefzFQEQjbeq4=";
+  };
+
+  env.CGO_ENABLED = 0;
+  env.HOME = "1";
+  subPackages = [ "cmd/nerdlog" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/dimonomid/nerdlog/version.version=${finalAttrs.version}"
+    "-X github.com/dimonomid/nerdlog/version.commit=${finalAttrs.src.rev}"
+    "-X github.com/dimonomid/nerdlog/version.date=1970-01-01T00:00:00Z"
+    "-X github.com/dimonomid/nerdlog/version.builtBy=nix@nixpkgs"
+  ];
+
+  vendorHash = "sha256-J3u8MXUXoMttj4dVKAcuMvqCOsbYzHnulunXxprV8hA=";
+
+  passthru.updateScript = nix-update-script { };
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+  versionCheckProgramArg = "--version";
+  versionCheckDontIgnoreEnvironment = true;
+
+  meta = {
+    changelog = "https://github.com/${finalAttrs.src.owner}/${finalAttrs.src.owner}/releases/tag/v${finalAttrs.version}";
+    homepage = "https://github.com/${finalAttrs.src.owner}/${finalAttrs.src.owner}";
+    description = "Fast, remote-first, multi-host TUI log viewer with timeline histogram and no central server";
+    license = lib.licenses.bsd2;
+    mainProgram = "${finalAttrs.pname}";
+    maintainers = with lib.maintainers; [ paepcke ];
+  };
+})
