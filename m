From: "Taufik Hidayat" <tfkhdyt@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] urban-cli: init at 0.2.4
Date: Sat, 29 Jun 2024 23:02:23 +0000
Message-ID: <323477.patch.662ad7a3f626@nixpkgs.nixlore.dev>
In-Reply-To: <323477@nixpkgs.nixlore.dev>
References: <323477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323477/commits/662ad7a3f626760fa964b63d699a2a3a29b85b90
X-GitHub-Login: tfkhdyt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ur/urban-cli/package.nix | 32 +++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/ur/urban-cli/package.nix

diff --git a/pkgs/by-name/ur/urban-cli/package.nix b/pkgs/by-name/ur/urban-cli/package.nix
new file mode 100644
index 000000000000..fb05c8e7686e
--- /dev/null
+++ b/pkgs/by-name/ur/urban-cli/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "urban-cli";
+  version = "0.2.4";
+
+  src = fetchFromGitHub {
+    owner = "tfkhdyt";
+    repo = "urban-cli";
+    rev = "v${version}";
+    hash = "sha256-URTEhtOiwb3IDyjRUtUmVTaeDXw4Beg0woWdGxeq098=";
+  };
+
+  vendorHash = "sha256-fEZzX+ecSWKITXczcwm5BGw5OWuixa4XKrEx8z0pxXQ=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "Blazingly fast command line interface for Urban Dictionary";
+    homepage = "https://github.com/tfkhdyt/urban-cli";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ tfkhdyt ];
+    mainProgram = "urban-cli";
+  };
+}
