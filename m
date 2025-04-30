From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] espansoPlugins.esperanto-accents: init at 0.1.0
Date: Wed, 30 Apr 2025 21:19:24 +0000
Message-ID: <403156.patch.1f2f5ae7bcbe@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/1f2f5ae7bcbe0fe22a9d4bdfe4ed559f63f3bd55
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/esperanto-accents/default.nix     | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/esperanto-accents/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/esperanto-accents/default.nix b/pkgs/by-name/es/espanso/plugins/esperanto-accents/default.nix
new file mode 100644
index 000000000000..2d5e26c64d92
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/esperanto-accents/default.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "esperanto-accents";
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
+    description = "A package to type Esperanto accents. Type a non-accented letter followed by x e.g. cx, gx, hx, jx, sx, ux to get the corresponding letter with accent.";
+    homepage = "https://github.com/alexmiranda/espanso-package-esperanto";
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
