From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/29] yaziPlugins.miller: init at 0-unstable-2025-08-28
Date: Sat, 05 Apr 2025 04:18:24 +0000
Message-ID: <396196.patch.009f451af174@nixpkgs.nixlore.dev>
In-Reply-To: <396196@nixpkgs.nixlore.dev>
References: <396196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396196/commits/009f451af174131b5356863e45000bbbf691025d
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ya/yazi/plugins/miller/default.nix        | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/ya/yazi/plugins/miller/default.nix

diff --git a/pkgs/by-name/ya/yazi/plugins/miller/default.nix b/pkgs/by-name/ya/yazi/plugins/miller/default.nix
new file mode 100644
index 000000000000..c83f51648c1d
--- /dev/null
+++ b/pkgs/by-name/ya/yazi/plugins/miller/default.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+stdenvNoCC.mkDerivation {
+  pname = "miller.yazi";
+  version = "0-unstable-2024-08-28";
+
+  src = fetchFromGitHub {
+    owner = "Reledia";
+    repo = "miller.yazi";
+    rev = "40e02654725a9902b689114537626207cbf23436";
+    hash = "sha256-GXZZ/vI52rSw573hoMmspnuzFoBXDLcA0fqjF76CdnY=";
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
+    description = "Miller, now in yazi.";
+    homepage = "https://github.com/Reledia/miller.yazi";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ khaneliman ];
+  };
+}
