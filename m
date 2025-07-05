From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unwaf: init at 0-unstable-2025-07-04
Date: Sat, 05 Jul 2025 10:55:16 +0000
Message-ID: <422687.patch.f33413359f7d@nixpkgs.nixlore.dev>
In-Reply-To: <422687@nixpkgs.nixlore.dev>
References: <422687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422687/commits/f33413359f7d612da94f320f1955954b6d5046e6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tool designed to help identify WAF bypasses using passive techniques

https://github.com/mmarting/unwaf
---
 pkgs/by-name/un/unwaf/package.nix | 32 +++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/un/unwaf/package.nix

diff --git a/pkgs/by-name/un/unwaf/package.nix b/pkgs/by-name/un/unwaf/package.nix
new file mode 100644
index 000000000000..c377aba3d45b
--- /dev/null
+++ b/pkgs/by-name/un/unwaf/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "unwaf";
+  version = "0-unstable-2025-07-04";
+
+  src = fetchFromGitHub {
+    owner = "mmarting";
+    repo = "unwaf";
+    rev = "06f19a49d048be1f92f395d04c43c9a2a36d2ab5";
+    hash = "sha256-9gM82vv7Qx4VQv7Ojg2rpmC6SN9olqF+07ovjn7Z3CM=";
+  };
+
+  vendorHash = "sha256-jCL0mEGuiUeruQq6u7wOczqNwT343xtMYkit6QKbZuk=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "Tool designed to help identify WAF bypasses using passive techniques";
+    homepage = "https://github.com/mmarting/unwaf";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "unwaf";
+  };
+}
