From: "FKouhai" <frandres00@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] statping-ng: init at 0.92.0
Date: Tue, 07 Jan 2025 20:09:50 +0000
Message-ID: <371906.patch.24c2ce0e33ce@nixpkgs.nixlore.dev>
In-Reply-To: <371906@nixpkgs.nixlore.dev>
References: <371906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371906/commits/24c2ce0e33cef6b552baad7cdc3773e23012e3ab
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/statping-ng/package.nix | 104 ++++++++++++++++++++++++
 1 file changed, 104 insertions(+)
 create mode 100644 pkgs/by-name/st/statping-ng/package.nix

diff --git a/pkgs/by-name/st/statping-ng/package.nix b/pkgs/by-name/st/statping-ng/package.nix
new file mode 100644
index 000000000000..149de8993d13
--- /dev/null
+++ b/pkgs/by-name/st/statping-ng/package.nix
@@ -0,0 +1,104 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  fetchYarnDeps,
+  go-rice,
+  lib,
+  nodejs,
+  stdenv,
+  yarnBuildHook,
+  yarnConfigHook,
+}:
+let
+  version = "0.92.0";
+
+  src = fetchFromGitHub {
+    owner = "statping-ng";
+    repo = "statping-ng";
+    tag = "v${version}";
+    hash = "sha256-E4sVIa8sKmjRcduATTHLklkr+LKX6KucDw42uVFhK4g=";
+  };
+
+  frontend = stdenv.mkDerivation {
+    pname = "statping-ng-frontend";
+    inherit version;
+    src = "${src}/frontend";
+
+    yarnOfflineCache = fetchYarnDeps {
+      yarnLock = "${src}/frontend/yarn.lock";
+      hash = "sha256-e8GyKIJ0RopRliVMVrY8eEd6Qx/gTKbW3biPCSqbRrQ=";
+    };
+
+    nativeBuildInputs = [
+      nodejs
+      yarnConfigHook
+      yarnBuildHook
+    ];
+
+    preBuild = ''
+      export NODE_OPTIONS=--openssl-legacy-provider
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p "$out"
+      cp -rt "$out" dist/* src/assets/scss public/robots.txt
+
+      runHook postInstall
+    '';
+  };
+in
+buildGoModule rec {
+  pname = "statping-ng";
+  inherit version src;
+
+  proxyVendor = true;
+  vendorHash = "sha256-ZcNOI5/Fs7/U8/re89YpJ3qlMaQStLrrNHXiHuBQwQk=";
+
+  postPatch = ''
+    ln -s "${frontend}" source/dist
+  '';
+
+  nativeBuildInputs = [
+    go-rice
+  ];
+
+  preBuild = ''
+    (cd source && rice embed-go)
+  '';
+
+  subPackages = [
+    "cmd/"
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.VERSION=${version}"
+  ];
+
+  tags = [
+    "netgo"
+    "ousergo"
+  ];
+
+  doCheck = false;
+
+  postInstall = ''
+    mv $out/bin/cmd $out/bin/statping-ng
+    $out/bin/statping-ng version | grep ${version} > /dev/null
+  '';
+
+  meta = {
+    description = "Status Page for monitoring your websites and applications with beautiful graphs, analytics, and plugins";
+    homepage = "https://github.com/statping-ng/statping-ng";
+    changelog = "https://github.com/statping-ng/statping-ng/releases/tag/v${src.tag}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      FKouhai
+    ];
+    platforms = lib.platforms.linux;
+    mainProgram = "statping-ng";
+  };
+}
