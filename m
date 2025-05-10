From: "dansbandit" <4530687+dansbandit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cerca: init at 0-unstable-2025-05-10
Date: Sat, 10 May 2025 01:01:39 +0000
Message-ID: <405743.patch.c0f2d8c5514a@nixpkgs.nixlore.dev>
In-Reply-To: <405743@nixpkgs.nixlore.dev>
References: <405743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405743/commits/c0f2d8c5514a1cfc094f94258bec2d0c157c613c
X-GitHub-Login: dansbandit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/cerca/package.nix | 32 +++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/ce/cerca/package.nix

diff --git a/pkgs/by-name/ce/cerca/package.nix b/pkgs/by-name/ce/cerca/package.nix
new file mode 100644
index 000000000000..b8787a7a47df
--- /dev/null
+++ b/pkgs/by-name/ce/cerca/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "cerca";
+  version = "0-unstable-2025-05-06";
+
+  src = fetchFromGitHub {
+    owner = "cblgh";
+    repo = "cerca";
+    rev = "a2706a35e3efc8b816b4374e24493548429041db";
+    hash = "sha256-FDlASFjI+D/iOH0r2Yd638aS0na19TxkN7Z1kD/o/fY";
+  };
+
+  vendorHash = "sha256-yfsI0nKfzyzmtbS9bSHRaD2pEgxN6gOKAA/FRDxJx40=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "Lean forum software";
+    homepage = "https://github.com/cblgh/cerca";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ dansbandit ];
+    mainProgram = "cerca";
+  };
+}
