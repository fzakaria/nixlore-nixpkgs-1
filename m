From: =?utf-8?q?Lo=C3=AFc_Reynier?= <loic@loicreynier.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] foxmarks: init at 2.1.0
Date: Fri, 18 Oct 2024 18:28:58 +0000
Message-ID: <349592.patch.5da4af11d134@nixpkgs.nixlore.dev>
In-Reply-To: <349592@nixpkgs.nixlore.dev>
References: <349592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349592/commits/5da4af11d134ebd5790cca5b69d581af46d15fdb
X-GitHub-Login: loicreynier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/foxmarks/package.nix | 30 ++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/fo/foxmarks/package.nix

diff --git a/pkgs/by-name/fo/foxmarks/package.nix b/pkgs/by-name/fo/foxmarks/package.nix
new file mode 100644
index 000000000000..c40a50a1eda4
--- /dev/null
+++ b/pkgs/by-name/fo/foxmarks/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  sqlite,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "foxmarks";
+  version = "2.1.0";
+
+  src = fetchFromGitHub {
+    owner = "zer0-x";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-tkmmu6A7vqK4yO9zHjVEeACaOHP3+hJQLBK7p/Svn7Q=";
+  };
+
+  cargoHash = "sha256-m3JtibgNHsZScxziNEu1ycslJocBXRbtloMWE0G5ZyM=";
+
+  buildInputs = [ sqlite ];
+
+  meta = {
+    description = "CLI read-only interface for Mozilla Firefox's bookmarks";
+    homepage = "https://github.com/zer0-x/foxmarks";
+    changelog = "https://github.com/zer0-x/foxmarks/blobl/v${version}/CHANGELOG.md";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ loicreynier ];
+  };
+}
