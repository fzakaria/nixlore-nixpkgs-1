From: "famfo" <famfo@famfo.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] carapace-bridge: init at 1.2.3
Date: Mon, 10 Feb 2025 19:49:15 +0000
Message-ID: <380979.patch.3a42b1eb90f1@nixpkgs.nixlore.dev>
In-Reply-To: <380979@nixpkgs.nixlore.dev>
References: <380979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380979/commits/3a42b1eb90f1a457641451619773fbc7017ba343
X-GitHub-Login: famfo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/carapace-bridge/package.nix | 44 +++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/ca/carapace-bridge/package.nix

diff --git a/pkgs/by-name/ca/carapace-bridge/package.nix b/pkgs/by-name/ca/carapace-bridge/package.nix
new file mode 100644
index 000000000000..d31854978aa9
--- /dev/null
+++ b/pkgs/by-name/ca/carapace-bridge/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule rec {
+  pname = "carapace-bridge";
+  version = "1.2.3";
+
+  src = fetchFromGitHub {
+    owner = "carapace-sh";
+    repo = "carapace-bridge";
+    tag = "v${version}";
+    hash = "sha256-RMItv9HAPsxnb0NGlDjqY8Of4cxf8xU1c8ZE8Ajz0ao=";
+  };
+
+  # buildGoModule try to run `go mod vendor` instead of `go work vendor` on the
+  # workspace if proxyVendor is off
+  proxyVendor = true;
+  vendorHash = "sha256-R2sk5yqhF+5pVWxCnEx+EKTvNPzg32/JguLMu6R3ETM=";
+
+  postPatch = ''
+    substituteInPlace cmd/carapace-bridge/main.go \
+      --replace-fail "var version = \"develop\"" "var version = \"$version\""
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Multi-shell completion bridge for carapace";
+    homepage = "https://carapace.sh/";
+    changelog = "https://github.com/carapace-sh/carapace-bridge/releases/tag/v${version}";
+    maintainers = with lib.maintainers; [ famfo ];
+    license = lib.licenses.mit;
+    mainProgram = "carapace-bridge";
+  };
+}
