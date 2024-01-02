From: "squalus" <squalus@squalus.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protoc-gen-js: init at 3.21.2
Date: Tue, 02 Jan 2024 19:24:19 +0000
Message-ID: <278332.patch.afa20430958b@nixpkgs.nixlore.dev>
In-Reply-To: <278332@nixpkgs.nixlore.dev>
References: <278332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278332/commits/afa20430958be8f666ebefc630a0fdab429effb5
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/protoc-gen-js/package.nix | 31 +++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/pr/protoc-gen-js/package.nix

diff --git a/pkgs/by-name/pr/protoc-gen-js/package.nix b/pkgs/by-name/pr/protoc-gen-js/package.nix
new file mode 100644
index 000000000000..88038093287a
--- /dev/null
+++ b/pkgs/by-name/pr/protoc-gen-js/package.nix
@@ -0,0 +1,31 @@
+{ stdenv, lib, fetchFromGitHub, buildBazelPackage, buildPackages, nix-update-script }:
+buildBazelPackage rec {
+  name = "protoc-gen-js";
+  version = "3.21.2";
+  inherit (buildPackages) bazel;
+  src = fetchFromGitHub {
+    owner = "protocolbuffers";
+    repo = "protobuf-javascript";
+    rev = "v${version}";
+    hash = "sha256-TmP6xftUVTD7yML7UEM/DB8bcsL5RFlKPyCpcboD86U=";
+  };
+  bazelTargets = [ "plugin_files" ];
+  removeRulesCC = false;
+  fetchAttrs.sha256 = "sha256-H0zTMCMFct09WdR/mzcs9FcC2OU/ZhGye7GAkx4tGa8=";
+  buildAttrs = {
+    installPhase = ''
+      mkdir -p $out/bin
+      cp bazel-bin/generator/protoc-gen-js $out/bin
+    '';
+  };
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "Protobuf JavaScript code generator";
+    homepage = "https://github.com/protocolbuffers/protobuf-javascript";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ squalus ];
+    mainProgram = "protoc-gen-js";
+  };
+}
