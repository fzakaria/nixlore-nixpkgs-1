From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] espansoPlugins.encircled-letters: init at 1.0.0
Date: Wed, 30 Apr 2025 21:19:17 +0000
Message-ID: <403156.patch.ee52d69a093f@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/ee52d69a093fb460043b57c3247fde0121d03513
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/encircled-letters/default.nix     | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/encircled-letters/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/encircled-letters/default.nix b/pkgs/by-name/es/espanso/plugins/encircled-letters/default.nix
new file mode 100644
index 000000000000..5c4ec3aa4933
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/encircled-letters/default.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "encircled-letters";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "espanso";
+    repo = "hub";
+    rev = "d62bde95fc6f6cf90d4c23ee243922037c053def";
+    hash = "sha256-1cPtknrIi+9uTQt0pMaOBnY3C1GAGXPAA4fIgBh5Wgs=";
+  };
+
+  meta = {
+    description = "Easy write enclosed or Ⓔⓝⓒⓘⓡⓒⓛⓔⓓ ⓛⓔⓣⓣⓔⓡⓢ";
+    homepage = "https://github.com/kopach/espanso-package-encircled-letters";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
