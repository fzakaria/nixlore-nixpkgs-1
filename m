From: "Felipe Pinto" <felipealexandrepinto@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] yaziPlugins.wl-clipboard: init at 0-unstable-2025-05-22
Date: Thu, 22 May 2025 22:48:30 +0000
Message-ID: <409938.patch.028028ae1916@nixpkgs.nixlore.dev>
In-Reply-To: <409938@nixpkgs.nixlore.dev>
References: <409938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409938/commits/028028ae1916b125c43756161cf7901dda63adaa
X-GitHub-Login: Felipe-9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ya/yazi/plugins/wl-clipboard/default.nix  | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/ya/yazi/plugins/wl-clipboard/default.nix

diff --git a/pkgs/by-name/ya/yazi/plugins/wl-clipboard/default.nix b/pkgs/by-name/ya/yazi/plugins/wl-clipboard/default.nix
new file mode 100644
index 000000000000..e3a96e781f3b
--- /dev/null
+++ b/pkgs/by-name/ya/yazi/plugins/wl-clipboard/default.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkYaziPlugin,
+}:
+mkYaziPlugin {
+  pname = "wl-clipboard.yazi";
+  version = "0-unstable-2025-05-22";
+
+  installPhase = ''
+    runHook preInstall
+
+    cp -r . $out
+    mv $out/init.lua $out/main.lua
+
+    runHook postInstall
+  '';
+
+  src = fetchFromGitHub {
+    owner = "grappas";
+    repo = "wl-clipboard.yazi";
+    rev = "c4edc4f6adf088521f11d0acf2b70610c31924f0";
+    hash = "sha256-jlZgN93HjfK+7H27Ifk7fs0jJaIdnOyY1wKxHz1wX2c=";
+  };
+
+  meta = {
+    description = "Wayland implementation of a simple system clipboard for yazi file manager";
+    homepage = "https://github.com/grappas/wl-clipboard.yazi";
+    license = lib.licenses.mit;
+    maintainters = with lib.maintainters; [ felipe-9 ];
+  };
+}
