From: "d-brasher" <175485311+d-brasher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zunit: init at 0.8.2
Date: Fri, 19 Jul 2024 14:41:20 +0000
Message-ID: <328451.patch.5094cfef184f@nixpkgs.nixlore.dev>
In-Reply-To: <328451@nixpkgs.nixlore.dev>
References: <328451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328451/commits/5094cfef184f89ae82f8fe69ef32c573dd50cda0
X-GitHub-Login: d-brasher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zu/zunit/package.nix | 95 +++++++++++++++++++++++++++++++
 1 file changed, 95 insertions(+)
 create mode 100644 pkgs/by-name/zu/zunit/package.nix

diff --git a/pkgs/by-name/zu/zunit/package.nix b/pkgs/by-name/zu/zunit/package.nix
new file mode 100644
index 000000000000..72e117a71ac0
--- /dev/null
+++ b/pkgs/by-name/zu/zunit/package.nix
@@ -0,0 +1,95 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  zsh,
+  revolver,
+  installShellFiles,
+  testers,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "zunit";
+  version = "0.8.2";
+
+  src = fetchFromGitHub {
+    owner = "zunit-zsh";
+    repo = "zunit";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-GkBewb795piCaniZJZpGEZFhKaNs8p8swV5z34OegPY=";
+    deepClone = true; # Needed in order to get "tests" folder
+  };
+
+  strictDeps = true;
+  doCheck = true;
+  doInstallCheck = true;
+
+  nativeBuildInputs = [
+    zsh
+    installShellFiles
+  ];
+  nativeCheckInputs = [ revolver ];
+  buildInputs = [
+    zsh
+    revolver
+  ];
+
+  postPatch = ''
+    for i in $(find src/ -type f -print); do
+      substituteInPlace $i \
+        --replace-warn " revolver " " ${lib.getExe revolver} "
+    done
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    zsh build.zsh
+
+    runHook postBuild
+  '';
+
+  checkPhase = ''
+    runHook preCheck
+
+    HOME="$TEMPDIR" zsh zunit
+
+    runHook postCheck
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 zunit $out/bin/zunit
+
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    installShellCompletion --cmd zunit --zsh zunit.zsh-completion
+  '';
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    PATH=$PATH:$out/bin zunit --help
+
+    runHook postInstallCheck
+  '';
+
+  passthru = {
+    tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Powerful testing framework for ZSH projects";
+    homepage = "https://zunit.xyz/";
+    downloadPage = "https://github.com/zunit-zsh/zunit/releases";
+    license = lib.licenses.mit;
+    mainProgram = "zunit";
+    inherit (zsh.meta) platforms;
+    maintainers = with lib.maintainers; [ d-brasher ];
+  };
+})
