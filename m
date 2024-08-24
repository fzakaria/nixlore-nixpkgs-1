From: "Rabindra Dhakal" <contact@qaidvoid.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sig: init at 0.1.3
Date: Sat, 24 Aug 2024 02:55:53 +0000
Message-ID: <336927.patch.46e1ee990c97@nixpkgs.nixlore.dev>
In-Reply-To: <336927@nixpkgs.nixlore.dev>
References: <336927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336927/commits/46e1ee990c97ba2ed37914291a6a8c5e1a8e8115
X-GitHub-Login: QaidVoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sig/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/si/sig/package.nix

diff --git a/pkgs/by-name/si/sig/package.nix b/pkgs/by-name/si/sig/package.nix
new file mode 100644
index 000000000000..c3f053ae53a4
--- /dev/null
+++ b/pkgs/by-name/si/sig/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "sig";
+  version = "0.1.3";
+
+  src = fetchFromGitHub {
+    owner = "ynqa";
+    repo = "sig";
+    rev = "v${version}";
+    hash = "sha256-nt/KV4ohFNZTJTwbNoSxb5v9zQwp+7ypvfMthL1yMus=";
+  };
+
+  cargoHash = "sha256-gZZ2aOsqVqGN3gCBZnBXzlFicMssNIEyRT688OuNMJc=";
+
+  meta = {
+    description = "Interactive grep (for streaming)";
+    homepage = "https://github.com/ynqa/sig";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ qaidvoid ];
+    mainProgram = "sig";
+  };
+}
