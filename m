From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] espansoPlugins.julia-completions: init at 1.7.0
Date: Wed, 30 Apr 2025 21:20:00 +0000
Message-ID: <403156.patch.1f2f76c17761@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/1f2f76c1776175329d3f0c08799437deefdf3898
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/julia-completions/default.nix     | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/julia-completions/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/julia-completions/default.nix b/pkgs/by-name/es/espanso/plugins/julia-completions/default.nix
new file mode 100644
index 000000000000..10440e0c5b37
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/julia-completions/default.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "julia-completions";
+  version = "1.7.0";
+
+  src = fetchFromGitHub {
+    owner = "espanso";
+    repo = "hub";
+    rev = "d62bde95fc6f6cf90d4c23ee243922037c053def";
+    hash = "sha256-1cPtknrIi+9uTQt0pMaOBnY3C1GAGXPAA4fIgBh5Wgs=";
+  };
+
+  meta = {
+    description = "Julia latex and emoji completions for espanso";
+    homepage = "https://github.com/lukeburns/espanso-julia-completions";
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
