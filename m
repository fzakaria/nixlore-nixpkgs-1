From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] espansoPlugins.kaomoji: init at 0.2.0
Date: Wed, 30 Apr 2025 21:20:03 +0000
Message-ID: <403156.patch.53b90aacb95a@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/53b90aacb95ae8ba09a93599a13efef172f006c8
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../es/espanso/plugins/kaomoji/default.nix    | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/kaomoji/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/kaomoji/default.nix b/pkgs/by-name/es/espanso/plugins/kaomoji/default.nix
new file mode 100644
index 000000000000..fa75d279f42b
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/kaomoji/default.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "kaomoji";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "espanso";
+    repo = "hub";
+    rev = "d62bde95fc6f6cf90d4c23ee243922037c053def";
+    hash = "sha256-1cPtknrIi+9uTQt0pMaOBnY3C1GAGXPAA4fIgBh5Wgs=";
+  };
+
+  meta = {
+    description = "plenty of fun kaomoji";
+    homepage = "https://gitlab.com/citrusmunch/espanso-kaomoji";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
