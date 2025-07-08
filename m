From: "installer" <installer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] gemini-cli-nightly: init at 0.1.9-nightly.250708.137ffec3
Date: Tue, 08 Jul 2025 14:41:05 +0000
Message-ID: <423498.patch.2aa65f3e33d8@nixpkgs.nixlore.dev>
In-Reply-To: <423498@nixpkgs.nixlore.dev>
References: <423498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423498/commits/2aa65f3e33d85b2ac0fee0449aebfc81b69b1f2b
X-GitHub-Login: batou069
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ge/gemini-cli-nightly/package.nix | 78 +++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 pkgs/by-name/ge/gemini-cli-nightly/package.nix

diff --git a/pkgs/by-name/ge/gemini-cli-nightly/package.nix b/pkgs/by-name/ge/gemini-cli-nightly/package.nix
new file mode 100644
index 000000000000..2b96a45cf60d
--- /dev/null
+++ b/pkgs/by-name/ge/gemini-cli-nightly/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  writeShellApplication,
+  cacert,
+  curl,
+  gnused,
+  jq,
+  nix-prefetch-github,
+  prefetch-npm-deps,
+  gitUpdater,
+  ...
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "gemini-cli";
+  version = "0.1.9-nightly.250708.137ffec3";
+
+  src = fetchFromGitHub {
+    owner = "google-gemini";
+    repo = "gemini-cli";
+    rev = "821abfc456cb4664f8e7cfdc5856b1dd6564fecd";
+    hash = "sha256-2w28N6Fhm6k3wdTYtKH4uLPBIOdELd/aRFDs8UMWMmU=";
+  };
+
+  npmDeps = fetchNpmDeps {
+    inherit (finalAttrs) src;
+    hash = "sha256-yoUAOo8OwUWG0gyI5AdwfRFzSZvSCd3HYzzpJRvdbiM=";
+  };
+
+  postPatch = ''
+    sed -i 's/"version": "0.1.5"/"version": "${finalAttrs.version}"/' package.json
+    sed -i 's/"version": "0.1.5"/"version": "${finalAttrs.version}"/' packages/cli/package.json
+    sed -i 's/"version": "0.1.5"/"version": "${finalAttrs.version}"/' packages/core/package.json
+  '';
+
+  preBuild = ''
+    mkdir -p packages/cli/src/generated
+    # The TypeScript source file
+    echo "export const GIT_COMMIT_INFO = { commitHash: '${finalAttrs.src.rev}' };" > packages/cli/src/generated/git-commit.ts
+    # The TypeScript declaration file to satisfy the strict compiler
+    echo "export const GIT_COMMIT_INFO: { commitHash: string };" > packages/cli/src/generated/git-commit.d.ts
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/{bin,share/gemini-cli}
+
+    cp -r node_modules $out/share/gemini-cli/
+
+    rm -f $out/share/gemini-cli/node_modules/@google/gemini-cli
+    rm -f $out/share/gemini-cli/node_modules/@google/gemini-cli-core
+    cp -r packages/cli $out/share/gemini-cli/node_modules/@google/gemini-cli
+    cp -r packages/core $out/share/gemini-cli/node_modules/@google/gemini-cli-core
+
+    ln -s $out/share/gemini-cli/node_modules/@google/gemini-cli/dist/index.js $out/bin/gemini
+    runHook postInstall
+  '';
+
+
+   postInstall = ''
+     chmod +x "$out/bin/gemini"
+   '';
+
+
+   passthru.updateScript = gitUpdater { };
+
+  meta = {
+    description = "AI agent that brings the power of Gemini directly into your terminal";
+    homepage = "https://github.com/google-gemini/gemini-cli";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ donteatoreo ];
+    platforms = lib.platforms.all;
+    mainProgram = "gemini";
+  };
+})
