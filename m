From: "kira malinova" <llathasa@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uwu-colors: init at 0.4.0
Date: Thu, 15 May 2025 18:27:28 +0000
Message-ID: <407421.patch.90b17462ed9c@nixpkgs.nixlore.dev>
In-Reply-To: <407421@nixpkgs.nixlore.dev>
References: <407421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407421/commits/90b17462ed9c2c5c3e2fd9095317d403cd77502c
X-GitHub-Login: q60
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uw/uwu-colors/package.nix | 28 ++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/uw/uwu-colors/package.nix

diff --git a/pkgs/by-name/uw/uwu-colors/package.nix b/pkgs/by-name/uw/uwu-colors/package.nix
new file mode 100644
index 000000000000..4ee85a766f2d
--- /dev/null
+++ b/pkgs/by-name/uw/uwu-colors/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  fetchFromGitea,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "uwu-colors";
+  version = "0.4.0";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "q60";
+    repo = "uwu_colors";
+    tag = finalAttrs.version;
+    hash = "sha256-qzqfLTww0m1rv/7oJZrHMk63CtOk4RzY+Owx0oqlVzI=";
+  };
+
+  cargoHash = "sha256-R/IZUFr8Cir34c+C7Kq6FTFEERiInGMF8yFcC0uQ7Us=";
+
+  meta = {
+    description = "Simple LSP server made to display colors via textDocument/documentColor";
+    mainProgram = "uwu_colors";
+    homepage = "https://codeberg.org/q60/uwu_colors";
+    license = lib.licenses.unlicense;
+    maintainers = with lib.maintainers; [ vel ];
+  };
+})
