From: "KSJ2000" <katsho123@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haiti: init at 3.0.0
Date: Tue, 11 Mar 2025 15:31:18 +0000
Message-ID: <389008.patch.109b3ce74fc3@nixpkgs.nixlore.dev>
In-Reply-To: <389008@nixpkgs.nixlore.dev>
References: <389008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389008/commits/109b3ce74fc31234dc48ba6cf8b76524102769a1
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/haiti/package.nix | 96 +++++++++++++++++++++++++++++++
 1 file changed, 96 insertions(+)
 create mode 100644 pkgs/by-name/ha/haiti/package.nix

diff --git a/pkgs/by-name/ha/haiti/package.nix b/pkgs/by-name/ha/haiti/package.nix
new file mode 100644
index 000000000000..e060ae0da620
--- /dev/null
+++ b/pkgs/by-name/ha/haiti/package.nix
@@ -0,0 +1,96 @@
+{
+  fetchFromGitHub,
+  lib,
+  makeWrapper,
+  ruby,
+  stdenv,
+  versionCheckHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "haiti";
+  version = "3.0.0";
+
+  src = fetchFromGitHub {
+    owner = "noraj";
+    repo = "haiti";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-1PGGlnbw8zg2sNEc85Un7no7elS5aPSfjzfmqovmiHk=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    ruby
+  ];
+
+  paintSrc = fetchFromGitHub {
+    owner = "janlelis";
+    repo = "paint";
+    rev = "7076784c5d57f178690d19e4f8644441ff73f518";
+    hash = "sha256-uITUfcZjOACeCGsozpUxAYd98Y9oFTgyXems2Q3aYRU=";
+  };
+
+  docoptSrc = fetchFromGitHub {
+    owner = "docopt";
+    repo = "docopt.rb";
+    rev = "794c47d7cb62ca71d65086623a55881449bc2f9e";
+    hash = "sha256-9DbKTPsZRRAqDkN2wMzBtbbtyKDcVSGmVDcekf4WBnw=";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    paintBuild=$(mktemp -d)
+    cp -r ${finalAttrs.paintSrc}/* $paintBuild
+    pushd $paintBuild
+      sed -i '/.github/d' paint.gemspec
+      sed -i '/.rspec/d' paint.gemspec
+      gem build -V paint.gemspec
+    popd
+    paintGem=$paintBuild/paint-2.3.0.gem
+
+    docoptBuild=$(mktemp -d)
+    cp -r ${finalAttrs.docoptSrc}/* $docoptBuild
+    pushd $docoptBuild
+      gem build -V docopt.gemspec
+    popd
+    docoptGem=$docoptBuild/docopt-0.6.1.gem
+
+    gem build -V haiti.gemspec
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    gem install -V $paintGem $docoptGem haiti-hash-${finalAttrs.version}.gem \
+    --install-dir=$out/lib \
+    --ignore-dependencies
+
+    for i in $out/lib/bin/*;
+    do
+      filename=$(basename $i)
+      makeWrapper ${lib.getExe ruby} $out/bin/$filename \
+      --set GEM_PATH $out/lib \
+      --add-flags $out/lib/bin/$filename
+    done
+
+    rm -rf $out/lib/{build_info,cache,doc,extensions,plugins}
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  meta = {
+    changelog = "https://github.com/noraj/haiti/releases/tag/v${finalAttrs.version}";
+    description = "CLI tool to identify hash types";
+    homepage = "https://github.com/noraj/haiti";
+    license = lib.licenses.mit;
+    mainProgram = "haiti";
+    maintainers = with lib.maintainers; [ KSJ2000 ];
+    platforms = lib.platforms.unix;
+  };
+})
