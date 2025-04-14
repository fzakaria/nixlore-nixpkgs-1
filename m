From: "Ngoc Nguyen" <baongoc124@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker-language-server: init at 0.3.4
Date: Mon, 14 Apr 2025 11:42:53 +0000
Message-ID: <398544.patch.67ec6f7e3558@nixpkgs.nixlore.dev>
In-Reply-To: <398544@nixpkgs.nixlore.dev>
References: <398544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398544/commits/67ec6f7e3558e94dd882637993132a59e91b2a81
X-GitHub-Login: baongoc124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../do/docker-language-server/package.nix     | 47 +++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/do/docker-language-server/package.nix

diff --git a/pkgs/by-name/do/docker-language-server/package.nix b/pkgs/by-name/do/docker-language-server/package.nix
new file mode 100644
index 000000000000..c6c06164e655
--- /dev/null
+++ b/pkgs/by-name/do/docker-language-server/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  docker,
+  gotestsum,
+}:
+
+buildGoModule rec {
+  pname = "docker-language-server";
+  version = "0.3.4";
+
+  src = fetchFromGitHub {
+    owner = "docker";
+    repo = "docker-language-server";
+    tag = "v${version}";
+    hash = "sha256-st7ZsifOJy2se0dgJHtonMSQC1hO8z3yhPYJ4H5nqAk=";
+  };
+
+  vendorHash = "sha256-Odyc1pGp52f8S2bXT7v4Rpk2H3vxr+DghsNcFUVU62k=";
+
+  nativeCheckInputs = [
+    docker
+    gotestsum
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+    gotestsum -- $(go list ./... | grep -vE "e2e-tests|/buildkit$|/scout$") -timeout 30s -skip "TestCollectDiagnostics"
+    go test $(go list ./... | grep e2e-tests) -timeout 120s -skip "TestPublishDiagnostics|TestHover"
+    runHook postCheck
+  '';
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X 'github.com/docker/docker-language-server/internal/pkg/cli/metadata.Version=${version}'"
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/docker/docker-language-server";
+    description = "Language server for providing language features for file types in the Docker ecosystem (Dockerfiles, Compose files, and Bake files)";
+    mainProgram = "docker-language-server";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ baongoc124 ];
+  };
+}
