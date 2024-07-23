From: "ByteSudoer" <ByteSudoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aicommit2: init at 2.1.5
Date: Tue, 23 Jul 2024 07:37:39 +0000
Message-ID: <329349.patch.8a68ecb19620@nixpkgs.nixlore.dev>
In-Reply-To: <329349@nixpkgs.nixlore.dev>
References: <329349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329349/commits/8a68ecb19620cb8c0d697234e40eaf507b608529
X-GitHub-Login: ByteSudoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/aicommit2/package.nix | 60 +++++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/ai/aicommit2/package.nix

diff --git a/pkgs/by-name/ai/aicommit2/package.nix b/pkgs/by-name/ai/aicommit2/package.nix
new file mode 100644
index 000000000000..d62b8c9fcbe0
--- /dev/null
+++ b/pkgs/by-name/ai/aicommit2/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  nodejs,
+  pnpm,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "aicommit2";
+  version = "2.1.5";
+
+  src = fetchFromGitHub {
+    owner = "tak-bro";
+    repo = "aicommit2";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-/bl0Qo4y3rDdGXIKTdjC5wtbeW1NUaIMkw5uzSQ+8Dk=";
+  };
+
+  pnpmDeps = pnpm.fetchDeps {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-y3IftcRhsDDyMZ2AE07WyY94mp0j6M6UVno7Qp8d/G8=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    pnpm.configHook
+  ];
+  buildInputs = [ nodejs ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    pnpm build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{bin,lib/aicommit2}
+    cp -r {dist,node_modules} $out/lib/aicommit2
+
+    ln -s $out/lib/aicommit2/dist/cli.mjs $out/bin/aicommit2
+    ln -s $out/lib/aicommit2/dist/cli.mjs $out/bin/aic2
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Reactive CLI that generates git commit messages with AI";
+    homepage = "https://github.com/tak-bro/aicommit2";
+    changelog = "https://github.com/tak-bro/aicommit2/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ByteSudoer ];
+    mainProgram = "aicommit2";
+    platforms = lib.platforms.all;
+  };
+})
