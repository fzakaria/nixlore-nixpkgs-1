From: "yvnth" <yashupress@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] is-it-slop: init at 0-unstable-2026-11-21
Date: Fri, 11 Dec 2026 11:42:05 +0000
Message-ID: <600744.patch.59b806a6d8cf@nixpkgs.nixlore.dev>
In-Reply-To: <600744@nixpkgs.nixlore.dev>
References: <600744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600744/commits/59b806a6d8cf0187fe0a280df79e0e684273132e
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/is-it-slop/package.nix | 38 ++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/is/is-it-slop/package.nix

diff --git a/pkgs/by-name/is/is-it-slop/package.nix b/pkgs/by-name/is/is-it-slop/package.nix
new file mode 100644
index 000000000000..09826d1d3f7c
--- /dev/null
+++ b/pkgs/by-name/is/is-it-slop/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  aws-lc,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "is-it-slop";
+  version = "0-unstable-2026-11-21";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "sermuns";
+    repo = "is-it-slop";
+    rev = "c486907b6ceaa6140ec8386b12eeb72d87849323";
+    hash = "sha256-4Srni7uHbyACh2Z3jpunbE+YfGfILvNCdx6ieYziP4A=";
+  };
+
+  cargoHash = "sha256-AJrhqRUwL7K8n5VxtFWBF9kSZZK/dyCxyqHm9iFkR8c=";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ aws-lc ];
+
+  doInstallCheck = false;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  meta = {
+    description = "CLI for detecting signs of LLM-generated code in Rust projects";
+    homepage = "https://github.com/sermuns/is-it-slop";
+    license = lib.licenses.wtfpl;
+    maintainers = with lib.maintainers; [ yvnth ];
+    mainProgram = "is-it-slop";
+  };
+}
