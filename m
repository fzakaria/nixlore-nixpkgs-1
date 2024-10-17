From: "a-kenji" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] theattyr: init at 0.1.10
Date: Thu, 17 Oct 2024 17:32:10 +0000
Message-ID: <349329.patch.eed65820f54c@nixpkgs.nixlore.dev>
In-Reply-To: <349329@nixpkgs.nixlore.dev>
References: <349329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349329/commits/eed65820f54cea021ab5cd8896b8b8626de1d5e5
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/theattyr/package.nix | 31 ++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/th/theattyr/package.nix

diff --git a/pkgs/by-name/th/theattyr/package.nix b/pkgs/by-name/th/theattyr/package.nix
new file mode 100644
index 000000000000..d23a00943eb2
--- /dev/null
+++ b/pkgs/by-name/th/theattyr/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "theattyr";
+  version = "0.1.10";
+
+  src = fetchFromGitHub {
+    owner = "orhun";
+    repo = "theattyr";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-gqgoG5JwGecm8MEqH36BvJyLuh6nDao1d9ydX1AlbgU=";
+  };
+
+  cargoHash = "sha256-LwJW1WTUa0iz4PeDOMmRr6H0XLhWOn9b4W3SUR+SHyc=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A terminal theater for playing VT100 art and animations";
+    homepage = "https://github.com/orhun/theattyr";
+    changelog = "https://github.com/orhun/theattyr/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ a-kenji ];
+    mainProgram = "theattyr";
+  };
+}
