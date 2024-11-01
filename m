From: "Vinny Meller" <vinnymeller@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh-contribs: init at 0.9.0
Date: Fri, 01 Nov 2024 17:12:33 +0000
Message-ID: <352927.patch.cd86b0581993@nixpkgs.nixlore.dev>
In-Reply-To: <352927@nixpkgs.nixlore.dev>
References: <352927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352927/commits/cd86b058199342194fb994366a44daea4f69786a
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/gh-contribs/package.nix | 49 +++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/gh/gh-contribs/package.nix

diff --git a/pkgs/by-name/gh/gh-contribs/package.nix b/pkgs/by-name/gh/gh-contribs/package.nix
new file mode 100644
index 000000000000..d3f769ea1b87
--- /dev/null
+++ b/pkgs/by-name/gh/gh-contribs/package.nix
@@ -0,0 +1,49 @@
+{
+  coreutils,
+  fetchFromGitHub,
+  gh,
+  lib,
+  makeWrapper,
+  nix-update-script,
+  stdenvNoCC,
+}:
+stdenvNoCC.mkDerivation rec {
+  pname = "gh-contribs";
+  version = "0.9.0";
+
+  src = fetchFromGitHub {
+    owner = "MintArchit";
+    repo = "gh-contribs";
+    rev = "v${version}";
+    hash = "sha256-yPJ9pmnbqR+fXH02Q5VMn0v2MuDQbPUpNzKw1awmKVE=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  installPhase = ''
+    install -D -m755 "gh-contribs" "$out/bin/gh-contribs"
+  '';
+
+  postFixup = ''
+    wrapProgram "$out/bin/gh-contribs" \
+      --prefix PATH : "${
+        lib.makeBinPath [
+          coreutils
+          gh
+        ]
+      }"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/MintArchit/gh-contribs";
+    description = "GitHub Contribution Graph CLI";
+    maintainers = [ lib.maintainers.vinnymeller ];
+    license = lib.licenses.unlicense;
+    mainProgram = "gh-contribs";
+    platforms = lib.platforms.all;
+  };
+}
