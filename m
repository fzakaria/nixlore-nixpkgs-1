From: =?utf-8?q?S=C3=A9bastien_Guimmara?= <sebastien.guimmara@oslandia.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] docker-color-output: init at 2.5.1
Date: Mon, 24 Feb 2025 17:56:40 +0000
Message-ID: <384824.patch.3093de2c6ad2@nixpkgs.nixlore.dev>
In-Reply-To: <384824@nixpkgs.nixlore.dev>
References: <384824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384824/commits/3093de2c6ad2344d8d823db2b3e29b6fc665a432
X-GitHub-Login: sguimmara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../do/docker-color-output/package.nix        | 33 +++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/do/docker-color-output/package.nix

diff --git a/pkgs/by-name/do/docker-color-output/package.nix b/pkgs/by-name/do/docker-color-output/package.nix
new file mode 100644
index 000000000000..5b6f643eb9dc
--- /dev/null
+++ b/pkgs/by-name/do/docker-color-output/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  nix-update-script,
+}:
+
+buildGoModule rec {
+  pname = "docker-color-output";
+  version = "2.5.1";
+
+  src = fetchFromGitHub {
+    owner = "devemio";
+    repo = "docker-color-output";
+    tag = version;
+    hash = "sha256-rnCZ+6t6iOiLBynp1EPshO+/otAdtu8yy1FqFkYB07w=";
+  };
+
+  vendorHash = null;
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Add color to the Docker CLI";
+    mainProgram = "docker-color-output";
+    license = lib.licenses.mit;
+    homepage = "https://github.com/devemio/docker-color-output";
+    changelog = "https://github.com/devemio/docker-color-output/releases/tag/${version}";
+    maintainers = with lib.maintainers; [ sguimmara ];
+  };
+}
