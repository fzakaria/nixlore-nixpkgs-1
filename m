From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] espansoPlugins.belarusian-letters: init at 0.1.0
Date: Wed, 30 Apr 2025 21:18:49 +0000
Message-ID: <403156.patch.c34cf0a8e940@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/c34cf0a8e940cde7c3daa41b5804a96f5f3e0909
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/belarusian-letters/default.nix    | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/belarusian-letters/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/belarusian-letters/default.nix b/pkgs/by-name/es/espanso/plugins/belarusian-letters/default.nix
new file mode 100644
index 000000000000..76206bbac019
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/belarusian-letters/default.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "belarusian-letters";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "espanso";
+    repo = "hub";
+    rev = "d62bde95fc6f6cf90d4c23ee243922037c053def";
+    hash = "sha256-1cPtknrIi+9uTQt0pMaOBnY3C1GAGXPAA4fIgBh5Wgs=";
+  };
+
+  meta = {
+    description = "Type belarusian letters without layout switching";
+    homepage = "https://github.com/jahy/espanso-package-belarusian-letters";
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
