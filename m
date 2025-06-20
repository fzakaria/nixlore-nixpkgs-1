From: =?utf-8?q?Eloi_Vallverd=C3=BA?= <eleloi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ccusage: init at 15.1.0
Date: Fri, 20 Jun 2025 00:58:41 +0000
Message-ID: <418299.patch.b13cf42a6b7c@nixpkgs.nixlore.dev>
In-Reply-To: <418299@nixpkgs.nixlore.dev>
References: <418299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418299/commits/b13cf42a6b7cd06e17788165cb91500bec9de0a1
X-GitHub-Login: eleloi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cc/ccusage/package.nix | 74 +++++++++++++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/cc/ccusage/package.nix

diff --git a/pkgs/by-name/cc/ccusage/package.nix b/pkgs/by-name/cc/ccusage/package.nix
new file mode 100644
index 000000000000..e3a095f90dad
--- /dev/null
+++ b/pkgs/by-name/cc/ccusage/package.nix
@@ -0,0 +1,74 @@
+{ stdenv, lib, fetchFromGitHub, bun, makeWrapper, nix-update-script, }:
+
+let
+  version = "15.1.0";
+  src = fetchFromGitHub {
+    owner = "ryoppippi";
+    repo = "ccusage";
+    tag = "v${version}";
+    hash = "sha256-yscqhjjm5oVCJq6XzB1rr4C7Axctlmw4OonUCYSQ6f0=";
+  };
+  ccusage-deps = stdenv.mkDerivation (finalAttrs: {
+    inherit version src;
+    pname = "ccusage-deps";
+    nativeBuildInputs = [ bun ];
+    buildPhase = ''
+      runHook preBuild
+
+      bun install --no-save --ignore-scripts
+
+      runHook postBuild
+    '';
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out
+      cp -r node_modules $out/
+
+      if [ -d docs ]; then
+        cp -r docs $out/
+      fi
+
+      runHook postInstall
+    '';
+    fixupPhase = ''
+      find $out -name "*.sh" -delete
+    '';
+    outputHash = "";
+    outputHashAlgo = "sha256";
+    outputHashMode = "recursive";
+  });
+
+in stdenv.mkDerivation {
+  inherit version src;
+  pname = "ccusage";
+  nativeBuildInputs = [ bun makeWrapper ];
+  buildPhase = ''
+    runHook preBuild
+
+    ln -s ${ccusage-deps}/node_modules ./node_modules
+
+    runHook postBuild
+  '';
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/share/ccusage
+    cp -r . $out/share/ccusage/
+
+    makeWrapper ${bun}/bin/bun $out/bin/ccusage \
+      --chdir "$out/share/ccusage" \
+      --add-flags "run ./src/index.ts"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description =
+      "CLI tool for analyzing Claude Code usage from local JSONL files";
+    mainProgram = "ccusage";
+    homepage = "https://github.com/ryoppippi/ccusage";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ eleloi ];
+  };
+}
