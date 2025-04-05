From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/29] yaziPlugins.sudo: init at 0-unstable-2025-02-08
Date: Sat, 05 Apr 2025 04:18:28 +0000
Message-ID: <396196.patch.456354cc453d@nixpkgs.nixlore.dev>
In-Reply-To: <396196@nixpkgs.nixlore.dev>
References: <396196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396196/commits/456354cc453db8f3503f266be322f6e421b6a396
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yazi/plugins/sudo/default.nix | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/ya/yazi/plugins/sudo/default.nix

diff --git a/pkgs/by-name/ya/yazi/plugins/sudo/default.nix b/pkgs/by-name/ya/yazi/plugins/sudo/default.nix
new file mode 100644
index 000000000000..be514225279b
--- /dev/null
+++ b/pkgs/by-name/ya/yazi/plugins/sudo/default.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+stdenvNoCC.mkDerivation {
+  pname = "sudo.yazi";
+  version = "0-unstable-2025-02-08";
+
+  src = fetchFromGitHub {
+    owner = "TD-Sky";
+    repo = "sudo.yazi";
+    rev = "af70636fbcf30ef17f77c5ffcfcbf1342c554be1";
+    hash = "sha256-IvTBAhZrbrNJ5nsLxr35V0ntQw89yXUdoU9ashbflYY=";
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
+    description = "Call `sudo` in yazi.";
+    homepage = "https://github.com/TD-Sky/sudo.yazi";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ khaneliman ];
+  };
+}
