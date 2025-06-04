From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.custom-sidebar: init at 10.2.0
Date: Wed, 04 Jun 2025 19:43:32 +0000
Message-ID: <414029.patch.c912c0f3210d@nixpkgs.nixlore.dev>
In-Reply-To: <414029@nixpkgs.nixlore.dev>
References: <414029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414029/commits/c912c0f3210d6ded130b4c698483fd2fb9242450
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-sidebar/package.nix                | 57 +++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/custom-sidebar/package.nix

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/custom-sidebar/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/custom-sidebar/package.nix
new file mode 100644
index 000000000000..f9ff95311ea7
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/custom-sidebar/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  pnpm,
+  nodejs,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "custom-sidebar";
+  version = "10.2.0";
+
+  src = fetchFromGitHub {
+    owner = "elchininet";
+    repo = "custom-sidebar";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-KJ22IAHMIDTyDvm0mPCYymXNEEEUr2Mx+jZTp6wjkko=";
+  };
+
+  pnpmDeps = pnpm.fetchDeps {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-V0lu91aLMIjcFsDfqXJldQGfJVALErrl49qMnR2hplw=";
+  };
+
+  nativeBuildInputs = [
+    pnpm.configHook
+    nodejs
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    pnpm run build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out"
+    cp dist/* "$out"
+
+    runHook postInstall
+  '';
+
+  passthru.entrypoint = "custom-sidebar-yaml.js";
+
+  meta = with lib; {
+    description = "Custom plugin that allows you to personalise the Home Assistant's sidebar per user or device basis";
+    homepage = "https://elchininet.github.io/custom-sidebar";
+    downloadPage = "https://github.com/elchininet/custom-sidebar";
+    changelog = "https://github.com/elchininet/custom-sidebar/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with maintainers; [ kranzes ];
+  };
+})
