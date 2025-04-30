From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] espansoPlugins.double-stroke-letters: init at 1.0.0
Date: Wed, 30 Apr 2025 21:19:13 +0000
Message-ID: <403156.patch.d0dfd1b7771e@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/d0dfd1b7771ef06cdf216b9dca8dab990e9c6ea7
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/double-stroke-letters/default.nix | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/double-stroke-letters/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/double-stroke-letters/default.nix b/pkgs/by-name/es/espanso/plugins/double-stroke-letters/default.nix
new file mode 100644
index 000000000000..9a50511b79ac
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/double-stroke-letters/default.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "double-stroke-letters";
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
+    description = "Easy write 𝕕𝕠𝕦𝕓𝕝𝕖 𝕤𝕥𝕣𝕠𝕜𝕖 𝕝𝕖𝕥𝕥𝕖𝕣𝕤";
+    homepage = "https://github.com/kopach/espanso-package-double-stroke-letters";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
