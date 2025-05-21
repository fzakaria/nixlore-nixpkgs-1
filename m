From: "nat" <nat@nekopon.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lucida-downloader: init at 0.2.0
Date: Wed, 21 May 2025 21:45:32 +0000
Message-ID: <409561.patch.2b1782e2a2a1@nixpkgs.nixlore.dev>
In-Reply-To: <409561@nixpkgs.nixlore.dev>
References: <409561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409561/commits/2b1782e2a2a12034f3dc15ad0a4e3247688cabeb
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lucida-downloader/package.nix | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/lu/lucida-downloader/package.nix

diff --git a/pkgs/by-name/lu/lucida-downloader/package.nix b/pkgs/by-name/lu/lucida-downloader/package.nix
new file mode 100644
index 000000000000..ce81a0aace4c
--- /dev/null
+++ b/pkgs/by-name/lu/lucida-downloader/package.nix
@@ -0,0 +1,32 @@
+{
+  fetchFromGitHub,
+  gitUpdater,
+  lib,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "lucida-downloader";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "jelni";
+    repo = "lucida-downloader";
+    tag = "v${version}";
+    hash = "sha256-9wXnxsgZZprUez3PggBWbTU/Vx7JFkNC7fuOiqWG87Y=";
+  };
+
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
+  cargoHash = "sha256-OfnCKFWUxpFu6NU4MNMCimXAbhspBf1n6Qz5ff7MHI4=";
+
+  meta = {
+    description = "Multithreaded client for downloading music for free with lucida";
+    homepage = "https://github.com/jelni/lucida-downloader";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "lucida";
+    maintainers = with lib.maintainers; [
+      surfaceflinger
+    ];
+  };
+}
