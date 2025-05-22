From: "Felipe Pinto" <felipealexandrepinto@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] yaziPlugins.eza-preview init at 0-unstable-2025-05-22
Date: Thu, 22 May 2025 22:48:34 +0000
Message-ID: <409938.patch.9b276ccd46e6@nixpkgs.nixlore.dev>
In-Reply-To: <409938@nixpkgs.nixlore.dev>
References: <409938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409938/commits/9b276ccd46e6990e29a950419c5a850f4ccc2dfc
X-GitHub-Login: Felipe-9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

added rm to the install phase to remove repo images, they are not needed
for plugin.
---
 .../ya/yazi/plugins/eza-preview/default.nix   | 33 +++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/ya/yazi/plugins/eza-preview/default.nix

diff --git a/pkgs/by-name/ya/yazi/plugins/eza-preview/default.nix b/pkgs/by-name/ya/yazi/plugins/eza-preview/default.nix
new file mode 100644
index 000000000000..0962f2a73774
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
+  meta = with lib; {
+    description = "yazi plugin to preview directories using eza, list and tree modes";
+    homepage = "https://github.com/sharklasers996/eza-preview.yazi";
+    license = licenses.mit;
+    maintainers = with maintainers; [ felipe-9 ];
+  };
+}
