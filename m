From: =?utf-8?q?Federico_Dami=C3=A1n_Schonborn?= <federicoschonborn@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] surgescript: init at 0.6.1
Date: Fri, 18 Apr 2025 16:17:37 +0000
Message-ID: <399784.patch.cb2436316f5a@nixpkgs.nixlore.dev>
In-Reply-To: <399784@nixpkgs.nixlore.dev>
References: <399784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399784/commits/cb2436316f5a116d6876d747aef243b8e4bb296f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Federico Damián Schonborn <federicoschonborn@disroot.org>
---
 pkgs/by-name/su/surgescript/package.nix | 42 +++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/su/surgescript/package.nix

diff --git a/pkgs/by-name/su/surgescript/package.nix b/pkgs/by-name/su/surgescript/package.nix
new file mode 100644
index 000000000000..6d340cb3e347
--- /dev/null
+++ b/pkgs/by-name/su/surgescript/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "surgescript";
+  version = "0.6.1";
+
+  src = fetchFromGitHub {
+    owner = "alemart";
+    repo = "surgescript";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-m6H9cyoUY8Mgr0FDqPb98PRJTgF7DgSa+jC+EM0TDEw=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    mainProgram = "surgescript";
+    description = "Scripting language for games";
+    homepage = "https://docs.opensurge2d.org/";
+    downloadPage = "https://github.com/alemart/surgescript";
+    changelog = "https://github.com/alemart/surgescript/blob/v${finalAttrs.version}/CHANGES.md";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ federicoschonborn ];
+  };
+})
