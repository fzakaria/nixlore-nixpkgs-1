From: "Bonus" <root@bonusplay.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ghidra: add findcrypt extension
Date: Fri, 20 Sep 2024 12:28:11 +0000
Message-ID: <343256.patch.a8fe9a45aebc@nixpkgs.nixlore.dev>
In-Reply-To: <343256@nixpkgs.nixlore.dev>
References: <343256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343256/commits/a8fe9a45aebcdaf1118b58016932306507ef629f
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ghidra/extensions.nix     |  2 ++
 .../ghidra/extensions/findcrypt/default.nix   | 28 +++++++++++++++++++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/tools/security/ghidra/extensions/findcrypt/default.nix

diff --git a/pkgs/tools/security/ghidra/extensions.nix b/pkgs/tools/security/ghidra/extensions.nix
index cae5b38c0e92..60070a316a0f 100644
--- a/pkgs/tools/security/ghidra/extensions.nix
+++ b/pkgs/tools/security/ghidra/extensions.nix
@@ -11,6 +11,8 @@ lib.makeScope newScope (self: {
     buildGhidraScripts
     ;
 
+  findcrypt = self.callPackage ./extensions/findcrypt { };
+
   ghidraninja-ghidra-scripts = self.callPackage ./extensions/ghidraninja-ghidra-scripts { };
 
   ghidra-delinker-extension = self.callPackage ./extensions/ghidra-delinker-extension {
diff --git a/pkgs/tools/security/ghidra/extensions/findcrypt/default.nix b/pkgs/tools/security/ghidra/extensions/findcrypt/default.nix
new file mode 100644
index 000000000000..e6d5918f9f1b
--- /dev/null
+++ b/pkgs/tools/security/ghidra/extensions/findcrypt/default.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGhidraExtension,
+}:
+let
+  version = "3.0.1";
+in
+buildGhidraExtension {
+  pname = "findcrypt";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "antoniovazquezblanco";
+    repo = "GhidraFindcrypt";
+    rev = "v${version}";
+    hash = "sha256-/KA95NdoQFvR6XSGCHkX+ySKfftK84hJ8zjAvt0+O0o=";
+  };
+
+  meta = {
+    description = "Ghidra analysis plugin to locate cryptographic constants";
+    homepage = "https://github.com/antoniovazquezblanco/GhidraFindcrypt";
+    downloadPage = "https://github.com/antoniovazquezblanco/GhidraFindcrypt/releases/tag/v${version}";
+    changelog = "https://github.com/antoniovazquezblanco/GhidraFindcrypt/releases/tag/v${version}";
+    license = lib.licenses.gpl3;
+    maintainers = [ lib.maintainers.BonusPlay ];
+  };
+}
