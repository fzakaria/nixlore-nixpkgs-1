From: "frectonz" <fraol0912@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mekuteriya: init at 0.1.5
Date: Sat, 10 Aug 2024 14:04:08 +0000
Message-ID: <333690.patch.471089ae2709@nixpkgs.nixlore.dev>
In-Reply-To: <333690@nixpkgs.nixlore.dev>
References: <333690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333690/commits/471089ae27093626bc36fe0c1ef6d7ebfcaa9147
X-GitHub-Login: frectonz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mekuteriya/package.nix | 28 ++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/me/mekuteriya/package.nix

diff --git a/pkgs/by-name/me/mekuteriya/package.nix b/pkgs/by-name/me/mekuteriya/package.nix
new file mode 100644
index 000000000000..43864d2560c5
--- /dev/null
+++ b/pkgs/by-name/me/mekuteriya/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "mekuteriya";
+  version = "0.1.5";
+
+  src = fetchFromGitHub {
+    owner = "frectonz";
+    repo = "mek-ut-er-ya";
+    rev = version;
+    hash = "sha256-bWp2UNrhCHY2DQWusGS9L9/jI2r23F34yLpuE6nuOD0=";
+  };
+
+  cargoHash = "sha256-WkrlQbNTP3lNEtlnAMrTd9lBo2Q4dECqtV29kmV8F7A=";
+
+  meta = {
+    description = "Ethiopian Calendar CLI";
+    homepage = "https://github.com/frectonz/mek-ut-er-ya";
+    mainProgram = "mekuteriya";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.frectonz ];
+    platforms = lib.platforms.all;
+  };
+}
