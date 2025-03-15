From: "pwnwriter" <hi@pwnwriter.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spider: init at 2.33.11
Date: Sat, 15 Mar 2025 00:50:08 +0000
Message-ID: <389981.patch.37b7f4020075@nixpkgs.nixlore.dev>
In-Reply-To: <389981@nixpkgs.nixlore.dev>
References: <389981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389981/commits/37b7f4020075a039b31d58c4e4c22e014bbced77
X-GitHub-Login: pwnwriter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update pkgs/by-name/sp/spider/package.nix

Co-authored-by: Gaétan Lepage <33058747+GaetanLepage@users.noreply.github.com>

Update pkgs/by-name/sp/spider/package.nix

Co-authored-by: Gaétan Lepage <33058747+GaetanLepage@users.noreply.github.com>

Update pkgs/by-name/sp/spider/package.nix

Co-authored-by: Gaétan Lepage <33058747+GaetanLepage@users.noreply.github.com>

Update pkgs/by-name/sp/spider/package.nix

Co-authored-by: Gaétan Lepage <33058747+GaetanLepage@users.noreply.github.com>
---
 pkgs/by-name/sp/spider/package.nix | 46 ++++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/sp/spider/package.nix

diff --git a/pkgs/by-name/sp/spider/package.nix b/pkgs/by-name/sp/spider/package.nix
new file mode 100644
index 000000000000..829edb4e584c
--- /dev/null
+++ b/pkgs/by-name/sp/spider/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "spider";
+  version = "2.33.11";
+
+  src = fetchFromGitHub {
+    owner = "spider-rs";
+    repo = "spider";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-wrtkBqq1wJWg+0K4+PILPdMQe1AFOhJ1dJHvwq2irQo=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-QxfnpiGHYYk8v0rR/eE6KHW1KdZQGuJPz1jGwtl27rs=";
+
+  # attempts to run the program on .git in src which is not deterministic
+  doCheck = false;
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = with lib; {
+    description = "Web crawler and scraper for Rust";
+    homepage = "https://github.com/spider-rs/spider";
+    changelog = "https://github.com/spider-rs/spider/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      pwnwriter
+    ];
+    mainProgram = "spider";
+  };
+})
