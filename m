From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] espansoPlugins.blackboardletters: init at 0.1.0
Date: Wed, 30 Apr 2025 21:18:53 +0000
Message-ID: <403156.patch.2367b9075a7f@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/2367b9075a7febbf9b16fc706e0f2c97071ba7ab
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/blackboardletters/default.nix     | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/blackboardletters/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/blackboardletters/default.nix b/pkgs/by-name/es/espanso/plugins/blackboardletters/default.nix
new file mode 100644
index 000000000000..552b9cf23bb1
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/blackboardletters/default.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "blackboardletters";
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
+    description = "Blackboard or double-barred lettering in Espanso";
+    homepage = "https://github.com/j6k4m8/espanso-blackboard";
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
