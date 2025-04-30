From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] espansoPlugins.aspnetboilerplate-aspzerohub: init at 0.1.1
Date: Wed, 30 Apr 2025 21:18:45 +0000
Message-ID: <403156.patch.e56c70075f67@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/e56c70075f6729adf3565b580922214411cb204e
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../aspnetboilerplate-aspzerohub/default.nix  | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/aspnetboilerplate-aspzerohub/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/aspnetboilerplate-aspzerohub/default.nix b/pkgs/by-name/es/espanso/plugins/aspnetboilerplate-aspzerohub/default.nix
new file mode 100644
index 000000000000..4dc05bdf37e1
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/aspnetboilerplate-aspzerohub/default.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "aspnetboilerplate-aspzerohub";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "espanso";
+    repo = "hub";
+    rev = "d62bde95fc6f6cf90d4c23ee243922037c053def";
+    hash = "sha256-1cPtknrIi+9uTQt0pMaOBnY3C1GAGXPAA4fIgBh5Wgs=";
+  };
+
+  meta = {
+    description = "A package to include aspnetboilerplate and aspnet zero shortcut code generation in espanso.";
+    homepage = "https://github.com/canmavi/aspboilerplate-aspzerohub";
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
