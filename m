From: "Arbel Arad" <arbel@spacetime.technology>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rockpass: init at 0.12.0
Date: Sat, 15 Mar 2025 10:13:06 +0000
Message-ID: <390088.patch.cd882cd96006@nixpkgs.nixlore.dev>
In-Reply-To: <390088@nixpkgs.nixlore.dev>
References: <390088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390088/commits/cd882cd9600623c0133dd6767c3e9aaa3e9347cf
X-GitHub-Login: Arbel-arad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rockpass/package.nix | 33 ++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/ro/rockpass/package.nix

diff --git a/pkgs/by-name/ro/rockpass/package.nix b/pkgs/by-name/ro/rockpass/package.nix
new file mode 100644
index 000000000000..91797cfa05a7
--- /dev/null
+++ b/pkgs/by-name/ro/rockpass/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  fetchFromGitLab,
+  rustPlatform,
+  sqlite,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "rockpass";
+  version = "0.12.0";
+
+  src = fetchFromGitLab {
+    owner = "ogarcia";
+    repo = "rockpass";
+    tag = version;
+    hash = "sha256-miCageYfAvDfg9hICeQCQg1rzBqbxusa8dCmknYFeZE=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-89l9+C0pWVSvETTIOOG7ALo5AZKDU5DkX3lmGtO2hBk=";
+
+  buildInputs = [
+    sqlite
+  ];
+
+  meta = {
+    description = "A small and ultrasecure LessPass database API server written in Rust";
+    homepage = "https://gitlab.com/ogarcia/rockpass";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ arbel-arad ];
+    mainProgram = "rockpass";
+  };
+}
