From: =?utf-8?q?Christina_S=C3=B8rensen?= <ces@fem.gg>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gemini-cli: init at latest
Date: Thu, 26 Jun 2025 06:02:42 +0000
Message-ID: <420119.patch.15a2509ee3b3@nixpkgs.nixlore.dev>
In-Reply-To: <420119@nixpkgs.nixlore.dev>
References: <420119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420119/commits/15a2509ee3b35b21ba1348ff2ca9fe5797767f25
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Christina Sørensen <ces@fem.gg>
---
 pkgs/by-name/ge/gemini-cli/package.nix | 64 ++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/ge/gemini-cli/package.nix

diff --git a/pkgs/by-name/ge/gemini-cli/package.nix b/pkgs/by-name/ge/gemini-cli/package.nix
new file mode 100644
index 000000000000..3204e6651c29
--- /dev/null
+++ b/pkgs/by-name/ge/gemini-cli/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  nodejs,
+  git,
+}:
+buildNpmPackage rec {
+  pname = "gemini-cli";
+  version = "latest";
+
+  src = fetchFromGitHub {
+    owner = "google-gemini";
+    repo = "gemini-cli";
+    rev = "ee5bf842eb5a4c6f19870a3c42eea35a8e3aacef";
+    hash = "sha256-84aCujYelXDegJMBYeGk4ykjIjo1uDFH74oITc4nh2c=";
+  };
+
+  npmDeps = fetchNpmDeps {
+    inherit src;
+    hash = "sha256-yoUAOo8OwUWG0gyI5AdwfRFzSZvSCd3HYzzpJRvdbiM=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    git
+  ];
+
+  preConfigure = ''
+    mkdir -p packages/generated
+    echo "export const GIT_COMMIT_INFO = { commitHash: '${src.rev}' };" > packages/generated/git-commit.ts
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib
+
+    cp -r node_modules $out/lib/
+
+    rm $out/lib/node_modules/@google/gemini-cli
+    rm $out/lib/node_modules/@google/gemini-cli-core
+
+    cp -r packages/cli $out/lib/node_modules/@google/gemini-cli
+    cp -r packages/core $out/lib/node_modules/@google/gemini-cli-core
+
+    mkdir -p $out/bin
+    ln -s ../lib/node_modules/@google/gemini-cli/dist/index.js $out/bin/gemini
+
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    chmod +x $out/bin/gemini
+  '';
+
+  meta = {
+    description = "A CLI for interacting with the Google Gemini family of models";
+    homepage = "https://github.com/google-gemini/gemini-cli";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ cafkafk ];
+  };
+}
