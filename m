From: "Malo Bourgon" <mbourgon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codex: init at 0.1.04160940
Date: Wed, 16 Apr 2025 20:02:35 +0000
Message-ID: <399308.patch.30876db20b68@nixpkgs.nixlore.dev>
In-Reply-To: <399308@nixpkgs.nixlore.dev>
References: <399308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399308/commits/30876db20b68252b900ee77a622ac3d88ca881fb
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codex/package.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/co/codex/package.nix

diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
new file mode 100644
index 000000000000..0722fd537422
--- /dev/null
+++ b/pkgs/by-name/co/codex/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage rec {
+  pname = "codex";
+  version = "0.1.04160940"; # from codex-cli/package.json
+
+  src = fetchFromGitHub {
+    owner = "openai";
+    repo = "codex";
+    rev = "e8afebac157f2069fc7ae0e33fb44c85ebf48892";
+    hash = "sha256-FW03PSmeyJPDPpWw4XEqKZQqEwjOV2VFVQWXmXBevYU=";
+  };
+
+  sourceRoot = "${src.name}/codex-cli";
+
+  npmDepsHash = "sha256-QdfO/p8oQnwIANeNRD0vD55v5lc9dHeaScpnpLqWdxc=";
+
+  meta = {
+    description = "Lightweight coding agent that runs in your terminal";
+    homepage = "https://github.com/openai/codex";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.malo ];
+    mainProgram = "codex";
+  };
+}
