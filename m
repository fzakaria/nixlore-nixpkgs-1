From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/29] yaziPlugins.starship: init at 25.2.7-unstable-2025-02-23
Date: Sat, 05 Apr 2025 04:18:30 +0000
Message-ID: <396196.patch.bab4c74cbffb@nixpkgs.nixlore.dev>
In-Reply-To: <396196@nixpkgs.nixlore.dev>
References: <396196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396196/commits/bab4c74cbffb645f0721a0f99c63d7dec0f22ec9
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ya/yazi/plugins/starship/default.nix      | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/ya/yazi/plugins/starship/default.nix

diff --git a/pkgs/by-name/ya/yazi/plugins/starship/default.nix b/pkgs/by-name/ya/yazi/plugins/starship/default.nix
new file mode 100644
index 000000000000..b24020a6ed1c
--- /dev/null
+++ b/pkgs/by-name/ya/yazi/plugins/starship/default.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+stdenvNoCC.mkDerivation {
+  pname = "starship.yazi";
+  version = "25.2.7-unstable-2025-02-23";
+
+  src = fetchFromGitHub {
+    owner = "Rolv-Apneseth";
+    repo = "starship.yazi";
+    rev = "6c639b474aabb17f5fecce18a4c97bf90b016512";
+    hash = "sha256-bhLUziCDnF4QDCyysRn7Az35RAy8ibZIVUzoPgyEO1A=";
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
+    description = "Starship prompt plugin for yazi.";
+    homepage = "https://github.com/Rolv-Apneseth/starship.yazi";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ khaneliman ];
+  };
+}
