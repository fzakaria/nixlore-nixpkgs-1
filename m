From: "Felipe Pinto" <felipealexandrepinto@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaziPlugins.eza-preview: init at 0-unstable-2025-05-22
Date: Thu, 22 May 2025 23:03:10 +0000
Message-ID: <409946.patch.edceec297d2f@nixpkgs.nixlore.dev>
In-Reply-To: <409946@nixpkgs.nixlore.dev>
References: <409946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409946/commits/edceec297d2f8bfb521ccde9f58ed7b37e937b7b
X-GitHub-Login: Felipe-9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ya/yazi/plugins/eza-preview/default.nix   | 33 +++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/ya/yazi/plugins/eza-preview/default.nix

diff --git a/pkgs/by-name/ya/yazi/plugins/eza-preview/default.nix b/pkgs/by-name/ya/yazi/plugins/eza-preview/default.nix
new file mode 100644
index 000000000000..241ef6e63627
--- /dev/null
+++ b/pkgs/by-name/ya/yazi/plugins/eza-preview/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkYaziPlugin,
+}:
+mkYaziPlugin {
+  pname = "eza-preview.yazi";
+  version = "0-unstable-2025-05-22";
+
+  installPhase = ''
+    runHook preInstall
+
+    cp -r . $out
+    mv $out/init.lua $out/main.lua
+    rm $out/*.png
+
+    runHook postInstall
+  '';
+
+  src = fetchFromGitHub {
+    owner = "sharklasers996";
+    repo = "eza-preview.yazi";
+    rev = "7ca4c2558e17bef98cacf568f10ec065a1e5fb9b";
+    hash = "sha256-ncOOCj53wXPZvaPSoJ5LjaWSzw1omHadKDrXdIb7G5U=";
+  };
+
+  meta = {
+    description = "yazi plugin to preview directories using eza, list and tree modes";
+    homepage = "https://github.com/sharklasers996/eza-preview.yazi";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.felipe-9 ];
+  };
+}
