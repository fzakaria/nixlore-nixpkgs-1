From: "Felipe Pinto" <felipealexandrepinto@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yaziPlugins.gitui: init at 0-unstable-2025-05-26
Date: Mon, 26 May 2025 16:22:27 +0000
Message-ID: <411158.patch.523818e7ca24@nixpkgs.nixlore.dev>
In-Reply-To: <411158@nixpkgs.nixlore.dev>
References: <411158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411158/commits/523818e7ca24622472403c5a683961e1cbf1c10e
X-GitHub-Login: Felipe-9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ya/yazi/plugins/gitui/default.nix | 33 +++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/ya/yazi/plugins/gitui/default.nix

diff --git a/pkgs/by-name/ya/yazi/plugins/gitui/default.nix b/pkgs/by-name/ya/yazi/plugins/gitui/default.nix
new file mode 100644
index 000000000000..bb1fff2babae
--- /dev/null
+++ b/pkgs/by-name/ya/yazi/plugins/gitui/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkYaziPlugin,
+}:
+let
+  pname = "gitui.yazi";
+in
+mkYaziPlugin {
+  inherit pname;
+  version = "0-unstable-2025-05-26";
+
+  src = fetchFromGitHub {
+    owner = "gclarkjr5";
+    repo = pname;
+    rev = "397e9cf9cff536a43e746d72e0e81fd5c3050d2d";
+    hash = "sha256-Bo16/5XuSxRhN6URwTBxuw0FTMHLF3nV1UDBQQJFHMM=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+    cp -r . $out
+    mv $out/init.lua $out/main.lua
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Plugin for Yazi to manage git repos with gitui";
+    homepage = "https://github.com/gclarkjr5/gitui.yazi";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ felipe-9 ];
+  };
+}
