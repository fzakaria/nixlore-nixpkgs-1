From: "peigongdsd" <peigong2013@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] d2hs: init at 4.1
Date: Thu, 29 May 2025 10:48:47 +0000
Message-ID: <412049.patch.f7c64722e523@nixpkgs.nixlore.dev>
In-Reply-To: <412049@nixpkgs.nixlore.dev>
References: <412049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412049/commits/f7c64722e523be288c75994b84aa4f6d4aea5d0b
X-GitHub-Login: peigongdsd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

	new file:   pkgs/by-name/d2/d2hs/package.nix
---
 pkgs/by-name/d2/d2hs/package.nix | 59 ++++++++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/d2/d2hs/package.nix

diff --git a/pkgs/by-name/d2/d2hs/package.nix b/pkgs/by-name/d2/d2hs/package.nix
new file mode 100644
index 000000000000..9c1075149773
--- /dev/null
+++ b/pkgs/by-name/d2/d2hs/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+  cmake,
+  pkg-config,
+  nlohmann_json,
+  spdlog,
+  argparse,
+  curl,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "d2hs";
+  version = "4.1";
+
+  src = fetchFromGitHub {
+    owner = "neboer";
+    repo = "DNS2HostsSyncer";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-AYORL/efnE5OiRyVAFMlJUsbL1XBG6QAKjGWOYv+iEM=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    nlohmann_json
+    spdlog
+    argparse
+    curl
+  ];
+
+  enableParallelBuilding = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 ./d2hs $out/bin/d2hs
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://github.com/Neboer/DNS2HostsSyncer";
+    description = "Small tool for periodically syncing dns records to hosts";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [
+      peigongdsd
+    ];
+    mainProgram = "d2hs";
+  };
+})
