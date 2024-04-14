From: =?utf-8?q?Simon_=C5=BDlender?= <pub.git@zlender.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] redocly-cli: rename to redocly
Date: Sun, 14 Apr 2024 19:13:06 +0000
Message-ID: <304094.patch.390a5cde6ade@nixpkgs.nixlore.dev>
In-Reply-To: <304094@nixpkgs.nixlore.dev>
References: <304094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304094/commits/390a5cde6ade84dbf6487de3d79916042ad20ed1
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redocly-cli/package.nix | 55 -----------------------
 pkgs/by-name/re/redocly/package.nix     | 58 +++++++++++++++++++++++++
 pkgs/top-level/aliases.nix              |  1 +
 3 files changed, 59 insertions(+), 55 deletions(-)
 delete mode 100644 pkgs/by-name/re/redocly-cli/package.nix
 create mode 100644 pkgs/by-name/re/redocly/package.nix

diff --git a/pkgs/by-name/re/redocly-cli/package.nix b/pkgs/by-name/re/redocly-cli/package.nix
deleted file mode 100644
index 0bdc2fee809b..000000000000
--- a/pkgs/by-name/re/redocly-cli/package.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{ lib
-, buildNpmPackage
-, fetchFromGitHub
-, makeWrapper
-}:
-
-buildNpmPackage rec {
-  pname = "redocly";
-  version = "1.12.0";
-
-  src = fetchFromGitHub {
-    owner = "Redocly";
-    repo = "redocly-cli";
-    rev = "@redocly/cli@${version}";
-    hash = "sha256-KfNwBRGDFNMsba+yjwUHiiO2BJbIl4pW1b3cvLBe+lk=";
-  };
-
-  npmDepsHash = "sha256-I3cxMw9zOZb9sfP8UUoHc1UJ0RpDqVn9D29arSdNob4=";
-
-  npmBuildScript = "prepare";
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  postBuild = ''
-    npm --prefix packages/cli run copy-assets
-  '';
-
-  postInstall = ''
-    rm $out/lib/node_modules/@redocly/cli/node_modules/@redocly/{cli,openapi-core}
-    cp -R packages/cli $out/lib/node_modules/@redocly/cli/node_modules/@redocly/cli
-    cp -R packages/core $out/lib/node_modules/@redocly/cli/node_modules/@redocly/openapi-core
-
-    mkdir $out/bin
-    makeWrapper $out/lib/node_modules/@redocly/cli/node_modules/@redocly/cli/bin/cli.js \
-      $out/bin/redocly-cli \
-      --set-default REDOCLY_TELEMETRY off \
-      --set-default CI true # Silence update messages
-  '';
-
-  installCheckPhase = ''
-    runHook preInstallCheck
-    $out/bin/redocly-cli --version
-    runHook postInstallCheck
-  '';
-
-  doInstallCheck = true;
-
-  meta = {
-    description = "Redocly CLI makes OpenAPI easy. Lint/validate to any standard, generate beautiful docs, and more.";
-    homepage = "https://github.com/Redocly/redocly-cli";
-    license = lib.licenses.mit;
-    mainProgram = "redocly-cli";
-    maintainers = with lib.maintainers; [ szlend ];
-  };
-}
diff --git a/pkgs/by-name/re/redocly/package.nix b/pkgs/by-name/re/redocly/package.nix
new file mode 100644
index 000000000000..eb1b0715d406
--- /dev/null
+++ b/pkgs/by-name/re/redocly/package.nix
@@ -0,0 +1,58 @@
+{ lib
+, buildNpmPackage
+, fetchFromGitHub
+, makeWrapper
+, redocly
+, testers
+}:
+
+buildNpmPackage rec {
+  pname = "redocly";
+  version = "1.12.0";
+
+  src = fetchFromGitHub {
+    owner = "Redocly";
+    repo = "redocly-cli";
+    rev = "@redocly/cli@${version}";
+    hash = "sha256-KfNwBRGDFNMsba+yjwUHiiO2BJbIl4pW1b3cvLBe+lk=";
+  };
+
+  npmDepsHash = "sha256-I3cxMw9zOZb9sfP8UUoHc1UJ0RpDqVn9D29arSdNob4=";
+
+  npmBuildScript = "prepare";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postBuild = ''
+    npm --prefix packages/cli run copy-assets
+  '';
+
+  postInstall = ''
+    rm $out/lib/node_modules/@redocly/cli/node_modules/@redocly/{cli,openapi-core}
+    cp -R packages/cli $out/lib/node_modules/@redocly/cli/node_modules/@redocly/cli
+    cp -R packages/core $out/lib/node_modules/@redocly/cli/node_modules/@redocly/openapi-core
+
+    mkdir $out/bin
+    makeWrapper $out/lib/node_modules/@redocly/cli/node_modules/@redocly/cli/bin/cli.js \
+      $out/bin/redocly \
+      --set-default REDOCLY_TELEMETRY off \
+      --set-default CI true # Silence update messages
+
+    # Symlink for backwards compatibility. Remove after 24.05.
+    ln -s $out/bin/redocly $out/bin/redocly-cli
+  '';
+
+  passthru = {
+    tests.version = testers.testVersion {
+      package = redocly;
+    };
+  };
+
+  meta = {
+    description = "Makes OpenAPI easy. Lint/validate to any standard, generate beautiful docs, and more";
+    homepage = "https://github.com/Redocly/redocly-cli";
+    license = lib.licenses.mit;
+    mainProgram = "redocly";
+    maintainers = with lib.maintainers; [ szlend ];
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index faa715ecd4f6..f6bccda40616 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1066,6 +1066,7 @@ mapAliases ({
   rccl = throw "'rccl' has been replaced with 'rocmPackages.rccl'"; # Added 2023-10-08
   rdc = throw "'rdc' has been replaced with 'rocmPackages.rdc'"; # Added 2023-10-08
   readline63 = throw "'readline63' has been replaced with 'readline'"; # Added 2024-02-10
+  redocly-cli = redocly; # Added 2024-04-14
   redpanda = redpanda-client; # Added 2023-10-14
   restya-board = throw "'restya-board' has been removed from nixpkgs, as it was broken and unmaintained"; # Added 2024-01-22
   retdec-full = throw "'retdec-full' is no longer needed, please use 'retdec'"; # Added 2024-02-05
