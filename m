From: "Anna Aurora" <anna@annaaurora.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flaci: init at 0-unstable-2024-12-10
Date: Fri, 22 Dec 2023 21:02:54 +0000
Message-ID: <276142.patch.1431978735c1@nixpkgs.nixlore.dev>
In-Reply-To: <276142@nixpkgs.nixlore.dev>
References: <276142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276142/commits/1431978735c1d46e7293b5c132d71227cc41b767
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Donovan Glover <donovan@dglover.co>
---
 pkgs/by-name/fl/flaci/package.nix | 52 +++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/fl/flaci/package.nix

diff --git a/pkgs/by-name/fl/flaci/package.nix b/pkgs/by-name/fl/flaci/package.nix
new file mode 100644
index 000000000000..7929a72be13a
--- /dev/null
+++ b/pkgs/by-name/fl/flaci/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  makeWrapper,
+  electron,
+}:
+
+buildNpmPackage {
+  pname = "flaci";
+  version = "0-unstable-2024-12-10";
+
+  src = fetchFromGitHub {
+    owner = "gitmh";
+    repo = "FLACI";
+    rev = "cc03bb2b4c8cf205d04936cc2110acd34397b789";
+    hash = "sha256-Wgkxlz4d1KNoPL9290D1qIbOqUYW/iAIWE9YL35Tfno=";
+  };
+
+  env = {
+    ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
+  };
+
+  npmDepsHash = "sha256-6X4R6D9GAe4DiIXCT62xKbHhLqdTE/BLlXJQKwt8oaQ=";
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+  dontNpmBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{bin,share/flaci}
+    cp -r * $out/share/flaci/
+    makeWrapper ${lib.getExe electron} $out/bin/FLACI \
+      --add-flags $out/share/flaci \
+      --add-flags "--no-sandbox"
+
+    runHook postInstall
+  '';
+
+  dontWrapGApps = true;
+
+  meta = {
+    description = "Create and test formal languages with automaton and create diagrams for them";
+    homepage = "https://flaci.com";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ annaaurora ];
+    mainProgram = "FLACI";
+  };
+}
