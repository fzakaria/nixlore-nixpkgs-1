From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] espansoPlugins.clipboard-lower-upper-win: init at 0.1.0
Date: Wed, 30 Apr 2025 21:19:00 +0000
Message-ID: <403156.patch.433c1b67602a@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/433c1b67602a93d5c069a4bc1d82dea0328b16fa
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../clipboard-lower-upper-win/default.nix     | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/clipboard-lower-upper-win/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/clipboard-lower-upper-win/default.nix b/pkgs/by-name/es/espanso/plugins/clipboard-lower-upper-win/default.nix
new file mode 100644
index 000000000000..5a73b17fda20
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/clipboard-lower-upper-win/default.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "clipboard-lower-upper-win";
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
+    description = "A simple espanso package to convert clipboard content to lower and upper case in Windows";
+    homepage = "https://github.com/saravanabalagi/espanso-clipboard-lower-upper-win";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ delafthi ];
+    platforms = lib.platforms.windows;
+  };
+}
