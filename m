From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jqjq: init at 0-unstable-2025-06-02
Date: Thu, 26 Jun 2025 04:04:47 +0000
Message-ID: <420108.patch.dfdc2ee42f3d@nixpkgs.nixlore.dev>
In-Reply-To: <420108@nixpkgs.nixlore.dev>
References: <420108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420108/commits/dfdc2ee42f3d64dbdc8f3c596fcfb4590cc1a50b
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jq/jqjq/package.nix | 77 ++++++++++++++++++++++++++++++++
 1 file changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/jq/jqjq/package.nix

diff --git a/pkgs/by-name/jq/jqjq/package.nix b/pkgs/by-name/jq/jqjq/package.nix
new file mode 100644
index 000000000000..e4e6b03d0b8e
--- /dev/null
+++ b/pkgs/by-name/jq/jqjq/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  makeBinaryWrapper,
+  nix-update-script,
+  bashNonInteractive,
+  jaq,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "jqjq";
+  version = "0-unstable-2025-06-02";
+
+  src = fetchFromGitHub {
+    owner = "wader";
+    repo = "jqjq";
+    rev = "46aabe64866de73bdc0b68cbaf6659266fe03254";
+    hash = "sha256-ypfT8L9ujBGbi1P2R1WmEN6lw3K2NI8d4GRZEcRhjx4=";
+  };
+
+  # So checkPhase can run
+  postPatch = "patchShebangs --build jqjq.jq";
+
+  strictDeps = true;
+  nativeBuildInputs = [ makeBinaryWrapper ];
+  buildInputs = [
+    bashNonInteractive
+  ];
+  dontBuild = true;
+
+  doCheck = true;
+  nativeCheckInputs = [
+    jaq
+    bashNonInteractive
+  ];
+
+  # For some reason it doesn't detect the Makefile
+  checkPhase = ''
+    runHook preCheck
+
+    make JQ=jaq test-jqjq
+
+    runHook postCheck
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/share"
+    cp jqjq.jq "$out/share/jqjq.jq"
+
+    makeWrapper "$out/share/jqjq.jq" "$out/bin/jqjq" \
+      --set JQ ${lib.getExe jaq}
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    "$out/bin/jqjq" --run-tests < ${finalAttrs.src}/jqjq.test
+
+    runHook postInstallCheck
+  '';
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "jq implementation in jq";
+    homepage = "https://github.com/wader/jqjq";
+    maintainers = with lib.maintainers; [ RossSmyth ];
+    mainProgram = "jqjq";
+    license = lib.licenses.mit;
+    platforms = jaq.meta.platforms;
+  };
+})
