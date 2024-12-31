From: "Kaushal M" <kaushal.m@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cyphernetes: init at v0.17.0
Date: Tue, 31 Dec 2024 02:07:22 +0000
Message-ID: <369554.patch.3ee1348f69e6@nixpkgs.nixlore.dev>
In-Reply-To: <369554@nixpkgs.nixlore.dev>
References: <369554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369554/commits/3ee1348f69e625c022c49f64675458e3a081d8e1
X-GitHub-Login: kshlm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cy/cyphernetes/package.nix | 82 +++++++++++++++++++++++++
 1 file changed, 82 insertions(+)
 create mode 100644 pkgs/by-name/cy/cyphernetes/package.nix

diff --git a/pkgs/by-name/cy/cyphernetes/package.nix b/pkgs/by-name/cy/cyphernetes/package.nix
new file mode 100644
index 000000000000..095f40bc904d
--- /dev/null
+++ b/pkgs/by-name/cy/cyphernetes/package.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nodejs,
+  nix-update-script,
+  pnpm_9,
+  stdenvNoCC,
+}:
+let
+  pname = "cyphernetes";
+  version = "0.17.0";
+  src = fetchFromGitHub {
+    owner = "AvitalTamir";
+    repo = "cyphernetes";
+    tag = "v${version}";
+    hash = "sha256-zVko3Vs2axLLP2I+jHRgeQsbgLZ9yP7NYDnZXntxdi8=";
+  };
+
+  cyphernetes-web-ui =
+    let
+      pname = "cyphernetes-web-ui";
+      sourceRoot = "${src.name}/web";
+    in
+    stdenvNoCC.mkDerivation {
+      inherit
+        pname
+        version
+        src
+        sourceRoot
+        ;
+
+      pnpmDeps = pnpm_9.fetchDeps {
+        inherit
+          pname
+          version
+          src
+          sourceRoot
+          ;
+        hash = "sha256-yIEulmfkwkK1O01rXNhBGO2lQRvU3Kn2e6OpBR7rlD8=";
+      };
+      nativeBuildInputs = [
+        nodejs
+        pnpm_9.configHook
+      ];
+      buildPhase = ''
+        runHook preBuild
+        pnpm build
+        runHook postBuild
+      '';
+      installPhase = ''
+        runHook preInstall
+        mkdir -p $out
+        cp -R dist/* $out/
+        runHook postInstall
+      '';
+    };
+in
+buildGoModule {
+  inherit pname version src;
+  vendorHash = "sha256-QthLrLhi+hWngtc11nyFPU63exHZ0mh3IWWa8YHXFPA=";
+  subPackages = [ "cmd/cyphernetes" ];
+  doCheck = false; # Tests need a kubeconfig with an active context configured
+  preBuild = ''
+    cp -r ${cyphernetes-web-ui} cmd/cyphernetes/web/
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://cyphernet.es/";
+    changelog = "https://github.com/AvitalTamir/cyphernetes/releases/tag/v${version}";
+    description = "Kubernetes query language";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      kshlm
+      stefankeidel
+    ];
+    mainProgram = "cyphernetes";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+}
