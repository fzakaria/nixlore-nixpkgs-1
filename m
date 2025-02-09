From: =?utf-8?q?=E7=BA=B3=E8=A5=BF=E5=A6=B2_=C2=B7_Nahida?= <me@nahida.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] zashboard: init at 1.62.1
Date: Sun, 09 Feb 2025 16:30:34 +0000
Message-ID: <380665.patch.feaf343ab6f3@nixpkgs.nixlore.dev>
In-Reply-To: <380665@nixpkgs.nixlore.dev>
References: <380665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380665/commits/feaf343ab6f37f0f61d378b6de20c3b9ce1bd81e
X-GitHub-Login: Buer-Nahida
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zashboard/package.nix | 56 +++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/za/zashboard/package.nix

diff --git a/pkgs/by-name/za/zashboard/package.nix b/pkgs/by-name/za/zashboard/package.nix
new file mode 100644
index 000000000000..80ef00447b96
--- /dev/null
+++ b/pkgs/by-name/za/zashboard/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  nodejs,
+  pnpm_9,
+  stdenv,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "zashboard";
+  version = "1.62.1";
+
+  src = fetchFromGitHub {
+    owner = "Zephyruso";
+    repo = "zashboard";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-RwbfJ6sZgRD21nMRAX/eKIN7n8oqA8wRYQUq9kLZB+w=";
+  };
+
+  nativeBuildInputs = [
+    pnpm_9.configHook
+    nodejs
+  ];
+
+  pnpmDeps = pnpm_9.fetchDeps {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-cY0x2VxPozKNFaoteKjfrINStkev8IO0BC9y/EMRVa0=";
+  };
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
+    cp -r ./dist $out
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Dashboard Using Clash API";
+    homepage = "https://github.com/Zephyruso/zashboard";
+    changelog = "https://github.com/Zephyruso/zashboard/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ Buer-Nahida ];
+  };
+})
