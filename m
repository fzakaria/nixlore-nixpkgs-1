From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opensa: init at 20230905
Date: Sat, 03 Aug 2024 09:28:38 +0000
Message-ID: <331953.patch.43403ab814ee@nixpkgs.nixlore.dev>
In-Reply-To: <331953@nixpkgs.nixlore.dev>
References: <331953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331953/commits/43403ab814ee8856ee7d6ddd59ed2863e195f007
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix #239764
---
 pkgs/by-name/op/opensa/package.nix | 44 ++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/op/opensa/package.nix

diff --git a/pkgs/by-name/op/opensa/package.nix b/pkgs/by-name/op/opensa/package.nix
new file mode 100644
index 000000000000..c121a7795777
--- /dev/null
+++ b/pkgs/by-name/op/opensa/package.nix
@@ -0,0 +1,44 @@
+{
+  breakpointHook,
+  curl,
+  dotnet-sdk,
+  fetchFromGitHub,
+  lib,
+  openra,
+  python3,
+  stdenv,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "open-sa";
+  version = "20230905";
+
+  src = fetchFromGitHub {
+    owner = "Dzierzan";
+    repo = "OpenSA";
+    rev = finalAttrs.version;
+    hash = "sha256-dLy8cUowUwsuxLMMnV/C0SlzqGsX1f4mpXYLykCF6xE=";
+  };
+
+  configurePhase = ''
+    echo "AUTOMATIC_ENGINE_MANAGEMENT=False" > user.config
+    echo "ENGINE_VERSION={DEV_VERSION}" >> user.config
+    echo "ENGINE_DIRECTORY=${openra.src}" >> user.config
+  '';
+
+  buildInputs = [ openra.nugetDeps ];
+
+  nativeBuildInputs = [
+    dotnet-sdk
+    curl
+    breakpointHook
+    python3
+  ];
+
+  meta = {
+    description = "This repository contains Swarm Assault remake project based on the OpenRA Mod SDK";
+    homepage = "https://github.com/Dzierzan/OpenSA";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ nim65s ];
+    mainProgram = "open-sa";
+  };
+})
