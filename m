From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inhibridge: init at 0.3.0
Date: Sat, 18 Nov 2023 11:02:59 +0000
Message-ID: <268276.patch.0407dd70a52d@nixpkgs.nixlore.dev>
In-Reply-To: <268276@nixpkgs.nixlore.dev>
References: <268276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268276/commits/0407dd70a52da26d8ba5bb9600c7be1da1f9c8bd
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/in/inhibridge/package.nix | 29 ++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/in/inhibridge/package.nix

diff --git a/pkgs/by-name/in/inhibridge/package.nix b/pkgs/by-name/in/inhibridge/package.nix
new file mode 100644
index 000000000000..4340d4a3e869
--- /dev/null
+++ b/pkgs/by-name/in/inhibridge/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitea,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "inhibridge";
+  version = "0.3.0";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "Scrumplex";
+    repo = "inhibridge";
+    rev = version;
+    hash = "sha256-cKVw3Gd4Ml8BeXjZqTN6ToeRzO9PI+Sn45gpltlRuWM=";
+  };
+
+  cargoHash = "sha256-uKSbxAsGUR2nYfdtiTR/bgPBQunqYLzx3+CmszNilPQ=";
+
+  meta = with lib; {
+    homepage = "https://codeberg.org/Scrumplex/inhibridge";
+    description = "Simple daemon that bridges freedesktop.org ScreenSaver inhibitions to systemd-inhibit";
+    platforms = platforms.linux;
+    license = licenses.agpl3Plus;
+    maintainers = with maintainers; [Scrumplex];
+    mainProgram = "inhibridge";
+  };
+}
+
