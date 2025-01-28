From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] play: init at 0.3.5
Date: Tue, 28 Jan 2025 07:52:19 +0000
Message-ID: <377500.patch.d9e7fc09f3a8@nixpkgs.nixlore.dev>
In-Reply-To: <377500@nixpkgs.nixlore.dev>
References: <377500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377500/commits/d9e7fc09f3a8408496bcaa8d48d5d15de66fffc5
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/play/package.nix | 42 ++++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/pl/play/package.nix

diff --git a/pkgs/by-name/pl/play/package.nix b/pkgs/by-name/pl/play/package.nix
new file mode 100644
index 000000000000..05fc04534c45
--- /dev/null
+++ b/pkgs/by-name/pl/play/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule rec {
+  pname = "play";
+  version = "0.3.5";
+
+  src = fetchFromGitHub {
+    owner = "paololazzari";
+    repo = "play";
+    tag = "v${version}";
+    hash = "sha256-31naTjYwCytytKXg9tQo2qx0hVoBwBwL7nVeoAV+/go=";
+  };
+
+  vendorHash = "sha256-9eP0rhsgpTttYrBG/BNk/ICtaM+zKNBz2H2cHuTSt30=";
+
+  modRoot = ".";
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = [ "version" ];
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "TUI playground for programs like grep, sed and awk";
+    homepage = "https://github.com/paololazzari/play";
+    changelog = "https://github.com/paololazzari/play/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ liberodark ];
+    mainProgram = "play";
+  };
+}
