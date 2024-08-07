From: "kfollesdal" <kristoffer.follesdal@eviny.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] databricks-cli: init at 0.227.0
Date: Wed, 07 Aug 2024 08:37:49 +0000
Message-ID: <332946.patch.c8e37dbf521f@nixpkgs.nixlore.dev>
In-Reply-To: <332946@nixpkgs.nixlore.dev>
References: <332946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332946/commits/c8e37dbf521f57e6273d4d1ff93537cdaa3878a6
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/databricks-cli/package.nix | 62 ++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/da/databricks-cli/package.nix

diff --git a/pkgs/by-name/da/databricks-cli/package.nix b/pkgs/by-name/da/databricks-cli/package.nix
new file mode 100644
index 000000000000..6ef7fb885233
--- /dev/null
+++ b/pkgs/by-name/da/databricks-cli/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  git,
+  python3,
+}:
+
+buildGoModule rec {
+  pname = "databricks-cli";
+  version = "0.227.0";
+
+  src = fetchFromGitHub {
+    owner = "databricks";
+    repo = "cli";
+    rev = "v${version}";
+    hash = "sha256-bmTPtxkVtGzjxgmXpIHus7vUUg3IKGWmlUT8iOU+dtM=";
+  };
+
+  vendorHash = "sha256-ItcGzgGIDQOnAwUA/mPy+oNjChKPTVo7QK3gsidB1xQ=";
+
+  excludedPackages = [ "bundle/internal" ];
+
+  postBuild = ''
+    mv "$GOPATH/bin/cli" "$GOPATH/bin/databricks"
+  '';
+
+  checkFlags =
+    "-skip="
+    + (lib.concatStringsSep "|" [
+      # Need network
+      "TestTerraformArchiveChecksums"
+      "TestExpandPipelineGlobPaths"
+      "TestRelativePathTranslationDefault"
+      "TestRelativePathTranslationOverride"
+    ]);
+
+  nativeCheckInputs = [
+    git
+    (python3.withPackages (
+      ps: with ps; [
+        setuptools
+        wheel
+      ]
+    ))
+  ];
+
+  preCheck = ''
+    # Some tested depends on git and remote url
+    git init
+    git remote add origin https://github.com/databricks/cli.git
+  '';
+
+  meta = with lib; {
+    description = "Databricks CLI";
+    mainProgram = "databricks";
+    homepage = "https://github.com/databricks/cli";
+    changelog = "https://github.com/databricks/cli/releases/tag/v${version}";
+    license = licenses.databricks;
+    maintainers = with maintainers; [ kfollesdal ];
+  };
+}
