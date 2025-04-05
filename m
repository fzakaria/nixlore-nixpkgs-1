From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/29] yaziPlugins.ouch: init at 0-unstable-2025-03-29
Date: Sat, 05 Apr 2025 04:18:27 +0000
Message-ID: <396196.patch.7e1fba2ecdba@nixpkgs.nixlore.dev>
In-Reply-To: <396196@nixpkgs.nixlore.dev>
References: <396196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396196/commits/7e1fba2ecdbab8c8c60e45cdc62ce0a6d9615026
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yazi/plugins/ouch/default.nix | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/ya/yazi/plugins/ouch/default.nix

diff --git a/pkgs/by-name/ya/yazi/plugins/ouch/default.nix b/pkgs/by-name/ya/yazi/plugins/ouch/default.nix
new file mode 100644
index 000000000000..926bb72682cd
--- /dev/null
+++ b/pkgs/by-name/ya/yazi/plugins/ouch/default.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+stdenvNoCC.mkDerivation {
+  pname = "ouch.yazi";
+  version = "0-unstable-2025-03-29";
+
+  src = fetchFromGitHub {
+    owner = "ndtoan96";
+    repo = "ouch.yazi";
+    rev = "558188d2479d73cafb7ad8fb1bee12b2b59fb607";
+    hash = "sha256-7X8uAiJ8vBXYBXOgyKhVVikOnTBGrdCcXOJemjQNolI=";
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
+    description = "A Yazi plugin to preview archives.";
+    homepage = "https://github.com/ndtoan96/ouch.yazi";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ khaneliman ];
+  };
+}
