From: "bandithedoge" <bandithedoge@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clap-info: init at 1.2.2
Date: Tue, 08 Jul 2025 19:19:52 +0000
Message-ID: <423576.patch.30cd02bd2855@nixpkgs.nixlore.dev>
In-Reply-To: <423576@nixpkgs.nixlore.dev>
References: <423576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423576/commits/30cd02bd28552ae05774b0a24cffb7641c14cf2e
X-GitHub-Login: bandithedoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clap-info/package.nix | 46 +++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/cl/clap-info/package.nix

diff --git a/pkgs/by-name/cl/clap-info/package.nix b/pkgs/by-name/cl/clap-info/package.nix
new file mode 100644
index 000000000000..e5e4da4594f1
--- /dev/null
+++ b/pkgs/by-name/cl/clap-info/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  nix-update-script,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "clap-info";
+  version = "1.2.2";
+
+  src = fetchFromGitHub {
+    owner = "free-audio";
+    repo = "clap-info";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-H2Nxx+p8uxm82qJbwfkKlAzyJkqC7c5tIexgghv38cY=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp clap-info $out/bin
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tool to show information about a CLAP plugin on the command line";
+    homepage = "https://github.com/free-audio/clap-info";
+    changelog = "https://github.com/free-audio/clap-info/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bandithedoge ];
+    mainProgram = "clap-info";
+    platforms = with lib.platforms; linux ++ darwin;
+  };
+})
