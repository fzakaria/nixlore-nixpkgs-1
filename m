From: "supinie" <86788874+supinie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cnsprcy: init at 0.2.0
Date: Tue, 30 Jul 2024 16:18:45 +0000
Message-ID: <331111.patch.3a79d83d5030@nixpkgs.nixlore.dev>
In-Reply-To: <331111@nixpkgs.nixlore.dev>
References: <331111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331111/commits/3a79d83d5030df93d65a671fe8886e310dc6ec90
X-GitHub-Login: supinie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cn/cnsprcy/package.nix | 33 +++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/cn/cnsprcy/package.nix

diff --git a/pkgs/by-name/cn/cnsprcy/package.nix b/pkgs/by-name/cn/cnsprcy/package.nix
new file mode 100644
index 000000000000..d4dcf267d5d7
--- /dev/null
+++ b/pkgs/by-name/cn/cnsprcy/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  fetchFromSourcehut,
+  rustPlatform,
+  sqlite,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "cnsprcy";
+  version = "0.2.0";
+
+  src = fetchFromSourcehut {
+    owner = "~xaos";
+    repo = pname;
+    rev = "v0.2.0";
+    hash = "sha256-f+DauSU4bT3EljY8/ig7jLnUgyDPEo2NSBQcPN0iKx0=";
+  };
+
+  cargoHash = "sha256-e9+nMz/FCtd5pnHSHA1RenWzrgIHyCf5eEDO4xMxGHk=";
+
+  RUSTC_BOOTSTRAP = true;
+
+  buildInputs = [ sqlite ];
+
+  meta = {
+    description = "End to end encrypted connections between trusted devices";
+    homepage = "https://git.sr.ht/~xaos/cnsprcy";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ supinie ];
+    mainProgram = "cnspr";
+    platforms = lib.platforms.linux;
+  };
+}
