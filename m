From: "Victor Nilsson" <victor.nilsson@etraveligroup.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] desed: init at master
Date: Thu, 05 Sep 2024 09:53:30 +0000
Message-ID: <339759.patch.a52dac7c2ffe@nixpkgs.nixlore.dev>
In-Reply-To: <339759@nixpkgs.nixlore.dev>
References: <339759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339759/commits/a52dac7c2ffe3b4e4d329991cf5c4e83ba026ea3
X-GitHub-Login: vinylen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/desed/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/de/desed/package.nix

diff --git a/pkgs/by-name/de/desed/package.nix b/pkgs/by-name/de/desed/package.nix
new file mode 100644
index 000000000000..a6909bbde844
--- /dev/null
+++ b/pkgs/by-name/de/desed/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "desed";
+  version = "1.2.1-unstable-2024-09-06";
+
+  src = fetchFromGitHub {
+    owner = "SoptikHa2";
+    repo = "desed";
+    rev = "master";
+    hash = "sha256-iCpEfefXXognk4YI1LLb3mwgaqMw4m3haq/gdS1JbQU=";
+  };
+
+  cargoHash = "sha256-z2qv394C0GhQC21HuLyvlNjrM65KFEZh1XLj+Y/B9ZM=";
+
+  meta = {
+    changelog = "https://github.com/SoptikHa2/desed/releases/tag/v1.2.1";
+    description = "Debugger for Sed: demystify and debug your sed scripts, from comfort of your terminal. ";
+    homepage = "https://github.com/SoptikHa2/desed";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ vinylen ];
+    mainProgram = "desed";
+  };
+}
