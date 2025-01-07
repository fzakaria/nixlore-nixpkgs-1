From: =?utf-8?q?Ga=C3=ABl_Reyrol?= <greyrol@kiosc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] watcher: init at 0.13.2
Date: Tue, 07 Jan 2025 08:28:50 +0000
Message-ID: <371724.patch.903e45c6c2e2@nixpkgs.nixlore.dev>
In-Reply-To: <371724@nixpkgs.nixlore.dev>
References: <371724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371724/commits/903e45c6c2e293a1eff450f113ac85aec1779ec2
X-GitHub-Login: gaelreyrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/watcher/package.nix | 32 +++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/wa/watcher/package.nix

diff --git a/pkgs/by-name/wa/watcher/package.nix b/pkgs/by-name/wa/watcher/package.nix
new file mode 100644
index 000000000000..24b0a7d00937
--- /dev/null
+++ b/pkgs/by-name/wa/watcher/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "watcher";
+  version = "0.13.2";
+
+  src = fetchFromGitHub {
+    owner = "e-dant";
+    repo = "watcher";
+    tag = version;
+    hash = "sha256-PpDeZBOdWJewZAyE1J1+IF8TxlkPXUuA9TDpQqtG8I4=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  meta = {
+    description = "Filesystem watcher. Works anywhere. Simple, efficient and friendly";
+    homepage = "https://github.com/e-dant/watcher";
+    changelog = "https://github.com/e-dant/watcher/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ gaelreyrol ];
+    mainProgram = "tw";
+    platforms = lib.platforms.all;
+  };
+}
