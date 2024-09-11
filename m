From: "Spencer Heywood" <github@heywoodlh.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openwhisk-cli: init 1.2.0
Date: Wed, 11 Sep 2024 22:21:56 +0000
Message-ID: <341263.patch.bfade15c7613@nixpkgs.nixlore.dev>
In-Reply-To: <341263@nixpkgs.nixlore.dev>
References: <341263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341263/commits/bfade15c76134f8c8911eb74f650e9cdaf10a59d
X-GitHub-Login: heywoodlh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openwhisk-cli/package.nix | 47 +++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/op/openwhisk-cli/package.nix

diff --git a/pkgs/by-name/op/openwhisk-cli/package.nix b/pkgs/by-name/op/openwhisk-cli/package.nix
new file mode 100644
index 000000000000..50d22b6baba1
--- /dev/null
+++ b/pkgs/by-name/op/openwhisk-cli/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  go-bindata,
+  go-bindata-assetfs,
+}:
+
+buildGoModule rec {
+  pname = "openwhisk-cli";
+  version = "1.2.0";
+
+  src = fetchFromGitHub {
+    owner = "apache";
+    repo = "openwhisk-cli";
+    rev = "refs/tags/${version}";
+    hash = "sha256-SdsfRuN4tsuTObETrES8VOrn2jgz3SucMXKvyUuuZYs=";
+  };
+
+  nativeBuildInputs = [
+    go-bindata
+    go-bindata-assetfs
+  ];
+
+  preBuild = ''
+    go-bindata -pkg wski18n -o wski18n/i18n_resources.go wski18n/resources
+    go mod tidy
+  '';
+
+  vendorHash = "sha256-FPlJZ5vz4fxjJ5yL4W21rELPSKrNmb3dXjkY4vzT1hQ=";
+  proxyVendor = true;
+
+  buildPhase = ''
+    runHook preBuild
+    go build -o $GOPATH/bin/wsk
+    runHook postBuild
+  '';
+
+  meta = {
+    description = "Apache OpenWhisk Command Line Interface";
+    homepage = "https://github.com/apache/openwhisk-cli";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.heywoodlh ];
+    mainProgram = "wsk";
+    changelog = "https://github.com/apache/openwhisk-cli/releases/tag/${version}";
+  };
+}
