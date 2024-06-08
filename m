From: "Karan" <kdhingra307@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flytectl: init at 0.9.1
Date: Sat, 08 Jun 2024 14:43:44 +0000
Message-ID: <318292.patch.e15413b64097@nixpkgs.nixlore.dev>
In-Reply-To: <318292@nixpkgs.nixlore.dev>
References: <318292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318292/commits/e15413b640977edce5cadf962630efb837e06bbb
X-GitHub-Login: kdhingra307
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flytectl/package.nix | 32 ++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/fl/flytectl/package.nix

diff --git a/pkgs/by-name/fl/flytectl/package.nix b/pkgs/by-name/fl/flytectl/package.nix
new file mode 100644
index 000000000000..1cc49cf1a54f
--- /dev/null
+++ b/pkgs/by-name/fl/flytectl/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "flytectl";
+  version = "0.9.1";
+
+  src = fetchFromGitHub {
+    owner = "flyteorg";
+    repo = "flytectl";
+    rev = "flytectl/${version}";
+    hash = "sha256-po7mAsGPUkCupo+WNHfAKlU/ko63NrTfx72pRs3q4bQ=";
+  };
+  # as by default HOME is a dummy directory
+  postBuild = ''
+    export HOME=$(pwd)
+  '';
+
+  vendorHash = "sha256-g6YtayaXntIhtPvKfbNlL08f6yL4u3hU8ZRyeSSD00I=";
+  sourceRoot = "${src.name}/flytectl";
+
+  meta = with lib; {
+    description = "Command-line Interface for Flyte";
+    homepage = "https://github.com/flyteorg/flyte";
+    license = licenses.asl20;
+    maintainers = [ maintainers.kdhingra307 ];
+    mainProgram = "flytectl";
+  };
+}
