From: "Eric Yen" <eric@ericyen.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] it-tools: init at 2024.5.13-a0bc346
Date: Fri, 05 Jul 2024 05:12:04 +0000
Message-ID: <324728.patch.8402c5f559dd@nixpkgs.nixlore.dev>
In-Reply-To: <324728@nixpkgs.nixlore.dev>
References: <324728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324728/commits/8402c5f559dd04bfd432ef8e0b2d11c6970e9da9
X-GitHub-Login: EricTheMagician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/it/it-tools/package.nix | 58 ++++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/it/it-tools/package.nix

diff --git a/pkgs/by-name/it/it-tools/package.nix b/pkgs/by-name/it/it-tools/package.nix
new file mode 100644
index 000000000000..704226e94105
--- /dev/null
+++ b/pkgs/by-name/it/it-tools/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nodejs,
+  pnpm,
+  nixosTests,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "it-tools";
+  version = "2024.5.13-a0bc346";
+
+  src = fetchFromGitHub {
+    owner = "CorentinTh";
+    repo = "it-tools";
+    rev = "v${version}";
+    hash = "sha256-hU+iPefnEt9MCipETAzaeguxi7aU9iyjwJdeddILJzU=";
+  };
+
+  pnpmDeps = pnpm.fetchDeps {
+    inherit pname version src;
+    hash = "sha256-hQwfJ0zLHyrvwbYa9hmQg0VWR1WwrZyR+hCmv+tHP3w=";
+  };
+  nativeBuildInputs = [
+    pnpm.configHook
+    nodejs
+  ];
+  buildPhase = ''
+    runHook preBuild
+
+    pnpm build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    cp -r dist $out
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    tests = nixosTests.n8n;
+  };
+
+  meta = with lib; {
+    description = "Collection of handy online tools for developers, with great UX";
+    homepage = "https://github.com/CorentinTh/it-tools";
+    changelog = "https://github.com/CorentinTh/it-tools/blob/${src.rev}/CHANGELOG.md";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ ericthemagician ];
+    mainProgram = "it-tools";
+    platforms = platforms.all;
+  };
+}
