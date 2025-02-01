From: "lyranico" <lyranico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] clashtui: init at 0.2.3
Date: Sat, 01 Feb 2025 22:13:25 +0000
Message-ID: <378672.patch.298768e82da9@nixpkgs.nixlore.dev>
In-Reply-To: <378672@nixpkgs.nixlore.dev>
References: <378672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378672/commits/298768e82da99755be9c78e63b2963c575116bbb
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clashtui/package.nix | 49 ++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/cl/clashtui/package.nix

diff --git a/pkgs/by-name/cl/clashtui/package.nix b/pkgs/by-name/cl/clashtui/package.nix
new file mode 100644
index 000000000000..96387976eb7c
--- /dev/null
+++ b/pkgs/by-name/cl/clashtui/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "clashtui";
+  version = "0.2.3";
+
+  src = fetchFromGitHub {
+    owner = "JohanChane";
+    repo = "clashtui";
+    tag = "v${version}";
+    hash = "sha256-2iQVYZrqo55EO0ZGn6ktP/3Py5v+LiVgrSYTtaxYXyQ=";
+  };
+
+  sourceRoot = "${src.name}/clashtui";
+
+  useFetchCargoVendor = true;
+
+  cargoHash = "sha256-8oDnumyn0Ry1AIWNLO2+1HSPsxkVLRLItgEVEXqSRFI=";
+
+  cargoBuildFlags = [ "--all-features" ];
+
+  checkFlags = [
+    # need fhs
+    "--skip=utils::config::test::test_save_and_load"
+  ];
+
+  doInstallCheck = true;
+
+  versionCheckProgramArg = "--version";
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  meta = {
+    description = "Mihomo (Clash.Meta) TUI Client";
+    homepage = "https://github.com/JohanChane/clashtui";
+    changelog = "https://github.com/JohanChane/clashtui/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    mainProgram = "clashtui";
+    maintainers = with lib.maintainers; [ lyranico ];
+    platforms = lib.platforms.linux;
+  };
+}
