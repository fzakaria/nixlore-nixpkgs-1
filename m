From: "eggflaw" <ozzygado127@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] luau-lsp: init at 1.28.1
Date: Wed, 20 Mar 2024 10:30:24 +0000
Message-ID: <297426.patch.21ec21e58165@nixpkgs.nixlore.dev>
In-Reply-To: <297426@nixpkgs.nixlore.dev>
References: <297426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297426/commits/21ec21e581652cddad9a7dd00879d087a99511f3
X-GitHub-Login: Eggflaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/luau-lsp/package.nix | 45 ++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/lu/luau-lsp/package.nix

diff --git a/pkgs/by-name/lu/luau-lsp/package.nix b/pkgs/by-name/lu/luau-lsp/package.nix
new file mode 100644
index 000000000000..8d9745cca7cb
--- /dev/null
+++ b/pkgs/by-name/lu/luau-lsp/package.nix
@@ -0,0 +1,45 @@
+{ fetchFromGitHub
+, stdenv
+, lib
+, cmake
+, gcc9
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "luau-lsp";
+  version = "1.28.1";
+
+  src = fetchFromGitHub {
+    owner = "JohnnyMorganz";
+    repo = "luau-lsp";
+    rev = finalAttrs.version;
+    hash = "sha256-5+m5tLX0DRHrV6yI/SXc39orpAu1DlBmpNQ/rt7LUjQ=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [ cmake ]
+    ++ lib.optional stdenv.isLinux gcc9;
+
+  buildPhase = ''
+    runHook preBuild
+    cmake ..
+    cmake --build . --target Luau.LanguageServer.CLI --config Release
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    cp ./luau-lsp $out/bin/luau-lsp
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Language Server for Luau";
+    homepage = "https://github.com/JohnnyMorganz/luau-lsp";
+    downloadPage = "https://github.com/JohnnyMorganz/luau-lsp/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ eggflaw ];
+    mainProgram = "luau-lsp";
+  };
+})
