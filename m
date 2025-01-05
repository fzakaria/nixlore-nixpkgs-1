From: "PAEPCKE, Michael" <git@paepcke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uniex: init at 0.1.6
Date: Sun, 05 Jan 2025 10:49:31 +0000
Message-ID: <371096.patch.8078889a4f7b@nixpkgs.nixlore.dev>
In-Reply-To: <371096@nixpkgs.nixlore.dev>
References: <371096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371096/commits/8078889a4f7bd51cfe3e992f5ec483915a92025c
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/uniex/package.nix | 36 +++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/un/uniex/package.nix

diff --git a/pkgs/by-name/un/uniex/package.nix b/pkgs/by-name/un/uniex/package.nix
new file mode 100644
index 000000000000..f935de5775e1
--- /dev/null
+++ b/pkgs/by-name/un/uniex/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildGoModule,
+  gitUpdater,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "uniex";
+  version = "0.1.6";
+
+  src = fetchFromGitHub {
+    owner = "paepckehh";
+    repo = "uniex";
+    tag = "v${version}";
+    hash = "sha256-LakiFi+4uYaDsLWAq4VXDoZMQU5MRLdFmsdBOglubzQ=";
+  };
+
+  vendorHash = "sha256-QLjeMSdvFSxnmnsKwTg4SDkc7xqx4csxTWJKOsRzcBI=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
+  meta = {
+    changelog = "https://github.com/paepckehh/uniex/releases/tag/v${version}";
+    homepage = "https://paepcke.de/uniex";
+    description = "Tool to export unifi network controller mongodb asset information [csv|json].";
+    license = lib.licenses.bsd3;
+    mainProgram = "uniex";
+    maintainers = with lib.maintainers; [ paepcke ];
+  };
+}
