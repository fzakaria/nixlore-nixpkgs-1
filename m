From: "Beriholic" <beriholic@petalmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] efile: init at 0.3.1
Date: Sun, 22 Jun 2025 06:02:48 +0000
Message-ID: <418921.patch.7963fa5b1068@nixpkgs.nixlore.dev>
In-Reply-To: <418921@nixpkgs.nixlore.dev>
References: <418921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418921/commits/7963fa5b10689b246532e431d2356ca47a2dfd23
X-GitHub-Login: Beriholic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ef/efile/package.nix | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/ef/efile/package.nix

diff --git a/pkgs/by-name/ef/efile/package.nix b/pkgs/by-name/ef/efile/package.nix
new file mode 100644
index 000000000000..de944f27e8bc
--- /dev/null
+++ b/pkgs/by-name/ef/efile/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule (finalAttrs: {
+  pname = "efile";
+  version = "0.3.1";
+
+  src = fetchFromGitHub {
+    owner = "Beriholic";
+    repo = "efile";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-qAPzGw+DQ1uKmZxCaZZSvcf59k5AsxHyXs339q2J2OU=";
+  };
+
+  vendorHash = "sha256-X/LCfIWlnCrNvgAdHED83Eppz2SLS9kvFdFsOuRGSZs=";
+
+  meta = {
+    description = "Cli tool for simple encryption of files";
+    homepage = "https://github.com/Beriholic/efile";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ beriholic ];
+    mainProgram = "efile";
+  };
+})
