From: "Casey Link" <unnamedrambler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mysql-backup: init at 1.0.0-rc3
Date: Thu, 28 Mar 2024 09:29:06 +0000
Message-ID: <299704.patch.c20356d7d475@nixpkgs.nixlore.dev>
In-Reply-To: <299704@nixpkgs.nixlore.dev>
References: <299704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299704/commits/c20356d7d47557130b0665f32d14292588916027
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/my/mysql-backup/package.nix | 28 ++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/my/mysql-backup/package.nix

diff --git a/pkgs/by-name/my/mysql-backup/package.nix b/pkgs/by-name/my/mysql-backup/package.nix
new file mode 100644
index 000000000000..7720e9ba2b13
--- /dev/null
+++ b/pkgs/by-name/my/mysql-backup/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+}:
+
+buildGoModule rec {
+  name = "mysql-backup";
+  version = "1.0.0-rc3";
+
+  src = fetchFromGitHub {
+    owner = "ramblurr";
+    repo = "mysql-backup";
+    rev = "da43226cce801e488efcf037529084f6da13df44";
+    hash = "sha256-gAJ05sWeo4MqG6rJXfArOypU1M8FHIzp5lLM560EsTo=";
+  };
+
+  vendorHash = "sha256-2pa9DKnkAhyF/XyDpPCcXJZbSaWQWoSsk3uTUEJAxPc=";
+
+  meta = {
+    description = "A simple way to manage MySQL backups and restores";
+    changelog = "https://github.com/databacker/mysql-backup/releases/tag/v${version}";
+    homepage = "https://github.com/databacker/mysql-backup";
+    license = lib.licenses.mit;
+    mainProgram = "mysql-backup";
+    maintainers = with lib.maintainers; [ ramblurr ];
+  };
+}
