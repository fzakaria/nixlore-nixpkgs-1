From: "Filip Czaplicki" <github@starsep.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh-branch: init at 0-unstable-2023-12-06
Date: Mon, 02 Jun 2025 09:52:37 +0000
Message-ID: <413186.patch.bfac20634dff@nixpkgs.nixlore.dev>
In-Reply-To: <413186@nixpkgs.nixlore.dev>
References: <413186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413186/commits/bfac20634dff7af3bfb44414af4f919b01928ca1
X-GitHub-Login: starsep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 pkgs/by-name/gh/gh-branch/package.nix | 40 +++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/gh/gh-branch/package.nix

diff --git a/pkgs/by-name/gh/gh-branch/package.nix b/pkgs/by-name/gh/gh-branch/package.nix
new file mode 100644
index 000000000000..8a6c118976a8
--- /dev/null
+++ b/pkgs/by-name/gh/gh-branch/package.nix
@@ -0,0 +1,40 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  makeWrapper,
+  fzf,
+  gh,
+}:
+
+stdenv.mkDerivation {
+  pname = "gh-branch";
+  version = "0-unstable-2023-12-06";
+
+  src = fetchFromGitHub {
+    owner = "mislav";
+    repo = "gh-branch";
+    rev = "7ed0aff7601dc4162e0cac8835ecd73409d8a009";
+    hash = "sha256-yiRSXU/jLi067i+gBb3cEHTOuo+w3oEVsGL0NN6shl8=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 $src/gh-branch $out/bin/gh-branch
+    wrapProgram $out/bin/gh-branch \
+        --prefix PATH : ${lib.makeBinPath [ fzf gh ]}
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "GitHub CLI extension for fuzzy finding, quickly switching between and deleting branches";
+    homepage = "https://github.com/mislav/gh-branch";
+    license = lib.licenses.unlicense;
+    maintainers = with lib.maintainers; [ starsep ];
+    mainProgram = "gh-branch";
+  };
+}
