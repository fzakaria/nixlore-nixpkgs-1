From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] file-compose: init at 0-unstable-2023-10-21
Date: Mon, 20 Jan 2025 01:40:23 +0000
Message-ID: <375213.patch.7ef6bfb6d284@nixpkgs.nixlore.dev>
In-Reply-To: <375213@nixpkgs.nixlore.dev>
References: <375213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375213/commits/7ef6bfb6d28414eac4652dda877b8944d5db5003
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/file-compose/package.nix | 28 ++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/fi/file-compose/package.nix

diff --git a/pkgs/by-name/fi/file-compose/package.nix b/pkgs/by-name/fi/file-compose/package.nix
new file mode 100644
index 000000000000..55507d80ae90
--- /dev/null
+++ b/pkgs/by-name/fi/file-compose/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitea,
+}:
+
+buildGoModule {
+  pname = "file-compose";
+  version = "0-unstable-2023-10-21";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "readeck";
+    repo = "file-compose";
+    rev = "afa938655d412556a0db74b202f9bcc1c40d8579";
+    hash = "sha256-rMANRqUQRQ8ahlxuH1sWjlGpNvbReBOXIkmBim/wU2o=";
+  };
+
+  vendorHash = "sha256-Qwixx3Evbf+53OFeS3Zr7QCkRMfgqc9hUA4eqEBaY0c=";
+
+  meta = {
+    description = "Simple tool and go library to perform content composition with YAML and JSON files";
+    homepage = "https://codeberg.org/readeck/file-compose";
+    license = lib.licenses.agpl3Only;
+    mainProgram = "file-compose";
+    maintainers = with lib.maintainers; [ ];
+  };
+}
