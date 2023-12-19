From: =?utf-8?q?Ga=C3=ABl_Reyrol?= <me@gaelreyrol.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tracetest: init at 0.15.4
Date: Tue, 19 Dec 2023 13:10:00 +0000
Message-ID: <275406.patch.4b8e60f1dd84@nixpkgs.nixlore.dev>
In-Reply-To: <275406@nixpkgs.nixlore.dev>
References: <275406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275406/commits/4b8e60f1dd841ebc303ccbe571f4d3bc51fc538b
X-GitHub-Login: gaelreyrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tracetest/package.nix | 98 +++++++++++++++++++++++++++
 1 file changed, 98 insertions(+)
 create mode 100644 pkgs/by-name/tr/tracetest/package.nix

diff --git a/pkgs/by-name/tr/tracetest/package.nix b/pkgs/by-name/tr/tracetest/package.nix
new file mode 100644
index 000000000000..68a5e89ac62e
--- /dev/null
+++ b/pkgs/by-name/tr/tracetest/package.nix
@@ -0,0 +1,98 @@
+{ lib
+, buildNpmPackage
+, buildGoModule
+, fetchFromGitHub
+, installShellFiles
+, testers
+, tracetest
+}:
+
+let
+  pname = "tracetest";
+  version = "0.15.4";
+  src = fetchFromGitHub {
+    owner = "kubeshop";
+    repo = "tracetest";
+    rev = "v${version}";
+    hash = "sha256-JOzQvG/10VL8s7D1X1M/lM+QUJlY+6z6NhUIhUhEsWA=";
+  };
+  ui = buildNpmPackage {
+    inherit pname version src;
+
+    sourceRoot = "source/web";
+
+    npmDepsHash = "sha256-2FhPXNyDBDvRlHawYOF3VRdp9nqacZMi01gboHCkxns=";
+
+    npmPackFlags = [ "--ignore-scripts" ];
+
+    env.CYPRESS_INSTALL_BINARY = 0;
+
+    installPhase = ''
+      runHook preInstall
+
+      cp -r build $out
+
+      runHook postInstall
+    '';
+  };
+in
+buildGoModule rec {
+  inherit pname version src;
+
+  vendorHash = "sha256-tB2arEMG0RCGuPR4QH73wDrAIZxdD0zEvOERoM/FTrw=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  subPackages = [ "cli" "server" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/kubeshop/tracetest/server/version.Version=${version}"
+    "-X github.com/kubeshop/tracetest/cli/version.Version=${version}"
+  ];
+
+  preBuild = ''
+    cp -r ${ui} web/build
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp $GOPATH/bin/cli $out/bin/tracetest
+    cp $GOPATH/bin/server $out/bin/tracetest-server
+
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    installShellCompletion --cmd tracetest \
+      --bash <($out/bin/tracetest completion bash) \
+      --fish <($out/bin/tracetest completion fish) \
+      --zsh <($out/bin/tracetest completion zsh)
+
+    installShellCompletion --cmd tracetest-server \
+      --bash <($out/bin/tracetest-server completion bash) \
+      --fish <($out/bin/tracetest-server completion fish) \
+      --zsh <($out/bin/tracetest-server completion zsh)
+  '';
+
+  passthru = {
+    inherit ui;
+    tests.version = testers.testVersion {
+      package = tracetest;
+      # tracetest CLI requires server to be setup
+      command = "tracetest-server version";
+    };
+  };
+
+  meta = with lib; {
+    changelog = "https://github.com/kubeshop/tracetest/releases/tag/v${version}";
+    description = "Build integration and end-to-end tests in minutes using OpenTelemetry and trace-based testing";
+    homepage = "https://github.com/kubeshop/tracetest";
+    license = licenses.mit;
+    mainProgram = "tracetest";
+    maintainers = with maintainers; [ gaelreyrol ];
+  };
+}
