From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] espansoPlugins.greek-letters-improved: init at 0.2.0
Date: Wed, 30 Apr 2025 21:19:43 +0000
Message-ID: <403156.patch.7c18278f61c6@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/7c18278f61c6555b210a3ad1d9f69d60ed87cf61
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../greek-letters-improved/default.nix        | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/greek-letters-improved/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/greek-letters-improved/default.nix b/pkgs/by-name/es/espanso/plugins/greek-letters-improved/default.nix
new file mode 100644
index 000000000000..6f7911589b8b
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/greek-letters-improved/default.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "greek-letters-improved";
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
+    description = "A package containing most of the Greek alphabet and some common variatons using Latex based naming scheme";
+    homepage = "https://github.com/jpmvferreira/espanso-mega-pack";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
