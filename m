From: "Kyle Petryszak" <6314611+ProjectInitiative@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gemini-cli: init at 0.1.1
Date: Wed, 25 Jun 2025 16:36:16 +0000
Message-ID: <419958.patch.a0e2be987037@nixpkgs.nixlore.dev>
In-Reply-To: <419958@nixpkgs.nixlore.dev>
References: <419958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419958/commits/a0e2be98703778f2e1663e3a09397761158b37d7
X-GitHub-Login: ProjectInitiative
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gemini-cli/package.nix | 51 ++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/ge/gemini-cli/package.nix

diff --git a/pkgs/by-name/ge/gemini-cli/package.nix b/pkgs/by-name/ge/gemini-cli/package.nix
new file mode 100644
index 000000000000..6cf615cacd70
--- /dev/null
+++ b/pkgs/by-name/ge/gemini-cli/package.nix
@@ -0,0 +1,51 @@
+{ lib, buildNpmPackage, fetchFromGitHub, nodejs, esbuild, typescript, git }:
+
+buildNpmPackage {
+  pname = "@google/gemini-cli";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "google-gemini";
+    repo = "gemini-cli";
+      src = fetchFromGitHub {
+    owner = "google-gemini";
+    repo = "gemini-cli";
+    rev = "af4dfd9327950d99cc2740b3cdd91e3186258a7a";
+    hash = "sha256-iUTdkaPVhC8DWFdzlhu7mGFRZnLLgL4eNrvmnveWzms=";
+  };
+
+  npmDepsHash = "sha256-2zyMrVykKtN+1ePQko9MVhm79p7Xbo9q0+r/P22buQA=";
+
+  nativeBuildInputs = [
+    nodejs
+    esbuild
+    typescript
+    git
+  ];
+
+  prepack = ''
+    mkdir -p packages/core/src
+    echo "export const GIT_COMMIT_INFO = { hash: 'unknown', date: 'unknown' };" > packages/core/src/git-commit-info.js
+  '';
+
+  postInstall = ''
+    # The path to the node_modules where the main package is installed
+    target_node_modules=$out/lib/node_modules/@google/gemini-cli/node_modules
+
+    # Remove the broken symlinks created by npm workspaces
+    rm -f $target_node_modules/@google/gemini-cli
+    rm -f $target_node_modules/@google/gemini-cli-core
+
+    # Copy the actual built workspace packages into node_modules
+    cp -r ./packages/cli $target_node_modules/@google/gemini-cli
+    cp -r ./packages/core $target_node_modules/@google/gemini-cli-core
+  '';
+
+  meta = with lib; {
+    description = "An open-source AI agent that brings the power of Gemini directly into your terminal.";
+    homepage = "https://github.com/google-gemini/gemini-cli";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ projectinitiative ];
+  };
+}
+
