From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] espansoPlugins.delays-characters: init at 0.1.0
Date: Wed, 30 Apr 2025 21:19:09 +0000
Message-ID: <403156.patch.06fcf376b136@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/06fcf376b136253a04a74176264eef4e9548d29f
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/delays-characters/default.nix     | 29 +++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/delays-characters/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/delays-characters/default.nix b/pkgs/by-name/es/espanso/plugins/delays-characters/default.nix
new file mode 100644
index 000000000000..b54a87e391f2
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/delays-characters/default.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+  python3,
+  python3Packages,
+}:
+mkEspansoPlugin {
+  pname = "delays-characters";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "espanso";
+    repo = "hub";
+    rev = "d62bde95fc6f6cf90d4c23ee243922037c053def";
+    hash = "sha256-1cPtknrIi+9uTQt0pMaOBnY3C1GAGXPAA4fIgBh5Wgs=";
+  };
+
+  buildInputs = [
+    python3
+    python3Packages.pynput
+  ];
+
+  meta = {
+    description = "A package to allow delays, and characters not supported by Espanso, to be injected using the Python pynput library.";
+    homepage = "https://github.com/smeech";
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
