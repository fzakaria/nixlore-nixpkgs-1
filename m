From: "x71c9" <108585118+x71c9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] atar: init at 0.1.25
Date: Sun, 29 Jun 2025 10:32:19 +0000
Message-ID: <420955.patch.0b2468bb21b6@nixpkgs.nixlore.dev>
In-Reply-To: <420955@nixpkgs.nixlore.dev>
References: <420955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420955/commits/0b2468bb21b6aff8b079b4ef9e53623ef7011a50
X-GitHub-Login: x71c9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atar/package.nix | 40 ++++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/at/atar/package.nix

diff --git a/pkgs/by-name/at/atar/package.nix b/pkgs/by-name/at/atar/package.nix
new file mode 100644
index 000000000000..7231c3693010
--- /dev/null
+++ b/pkgs/by-name/at/atar/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "atar";
+  version = "0.1.25";
+
+  src = fetchFromGitHub {
+    owner = "x71c9";
+    repo = "atar";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-aMOovfJ9Srex/dBHz7hRMYmDkCbpXPOFHjU+VM/qqi8=";
+  };
+
+  cargoHash = "sha256-6q+0YQeY38tVQdnJw3x80binLw4dLQNGNMX0PH/+KjA=";
+
+  nativeInstallCheckInputs = [ lib.versionCheckHook ];
+
+  meta = {
+    description = "Ephemeral Terraform runner that applies a configuration on start, displays output variables, and automatically destroys all resources on exit or failure";
+    homepage = "https://github.com/x71c9/atar";
+    changelog = "https://github.com/x71c9/atar/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ x71c9 ];
+    mainProgram = "atar";
+  };
+
+  passthru = {
+    versionCheckHook = true;
+    updateScript = lib.nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "v([0-9.]+)"
+      ];
+    };
+  };
+})
