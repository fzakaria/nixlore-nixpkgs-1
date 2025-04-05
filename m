From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/29] yaziPlugins.bypass: init at 0-unstable-2025-02-16
Date: Sat, 05 Apr 2025 04:18:31 +0000
Message-ID: <396196.patch.a4bc0854b3fc@nixpkgs.nixlore.dev>
In-Reply-To: <396196@nixpkgs.nixlore.dev>
References: <396196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396196/commits/a4bc0854b3fc56626f3549fe889fb27d969c5e92
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ya/yazi/plugins/bypass/default.nix        | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/ya/yazi/plugins/bypass/default.nix

diff --git a/pkgs/by-name/ya/yazi/plugins/bypass/default.nix b/pkgs/by-name/ya/yazi/plugins/bypass/default.nix
new file mode 100644
index 000000000000..66f1a52e0d93
--- /dev/null
+++ b/pkgs/by-name/ya/yazi/plugins/bypass/default.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+stdenvNoCC.mkDerivation {
+  pname = "bypass.yazi";
+  version = "0-unstable-2025-02-16";
+
+  src = fetchFromGitHub {
+    owner = "Rolv-Apneseth";
+    repo = "bypass.yazi";
+    rev = "ecb1f7f6fd305ff4ffff548fa955595af6b26e60";
+    hash = "sha256-XXp4XflrVrs8FrUCRUbSxWZTSGPrIGrpqvB1pARerKQ=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    cp -r . $out
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Yazi plugin for skipping directories with only a single sub-directory.";
+    homepage = "https://github.com/Rolv-Apneseth/bypass.yazi";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ khaneliman ];
+  };
+}
