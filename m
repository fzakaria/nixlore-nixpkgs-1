From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jellyfin-rpc: init at 1.3.0
Date: Fri, 18 Oct 2024 20:43:21 +0000
Message-ID: <349628.patch.408a0a97c02c@nixpkgs.nixlore.dev>
In-Reply-To: <349628@nixpkgs.nixlore.dev>
References: <349628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349628/commits/408a0a97c02c2e019d83b8634aef80822ecff40a
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jellyfin-rpc/package.nix | 39 ++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/je/jellyfin-rpc/package.nix

diff --git a/pkgs/by-name/je/jellyfin-rpc/package.nix b/pkgs/by-name/je/jellyfin-rpc/package.nix
new file mode 100644
index 000000000000..e0120e9d6b98
--- /dev/null
+++ b/pkgs/by-name/je/jellyfin-rpc/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  rustPlatform,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "jellyfin-rpc";
+  version = "1.3.0";
+
+  src = fetchFromGitHub {
+    owner = "Radiicall";
+    repo = "jellyfin-rpc";
+    rev = "refs/tags/${version}";
+    hash = "sha256-sr82lTOr6RUvYD0CVZMyyRAFjai1oLnRWIszuu7/jE0=";
+  };
+
+  cargoHash = "sha256-KHbYM7aWgch+DWF46DpFCCt7JoKR0sasuFO3xPOytWA=";
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Displays the content you're currently watching on Discord";
+    homepage = "https://github.com/Radiicall/jellyfin-rpc";
+    changelog = "https://github.com/Radiicall/jellyfin-rpc/releases/tag/${version}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ getchoo ];
+    mainProgram = "jellyfin-rpc";
+  };
+}
