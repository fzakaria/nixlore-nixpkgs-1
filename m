From: "encode42" <me@encode42.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mrpack-install: init at 0.16.10
Date: Fri, 14 Feb 2025 05:16:16 +0000
Message-ID: <381959.patch.a6f2e1f2f148@nixpkgs.nixlore.dev>
In-Reply-To: <381959@nixpkgs.nixlore.dev>
References: <381959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381959/commits/a6f2e1f2f1486688a060daccb539517846381a12
X-GitHub-Login: encode42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mr/mrpack-install/package.nix | 82 ++++++++++++++++++++++
 1 file changed, 82 insertions(+)
 create mode 100644 pkgs/by-name/mr/mrpack-install/package.nix

diff --git a/pkgs/by-name/mr/mrpack-install/package.nix b/pkgs/by-name/mr/mrpack-install/package.nix
new file mode 100644
index 000000000000..aa232e169d9b
--- /dev/null
+++ b/pkgs/by-name/mr/mrpack-install/package.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  buildPackages,
+  installShellFiles,
+  nix-update-script,
+}:
+
+let
+  version = "0.16.10";
+in
+buildGoModule {
+  pname = "mrpack-install";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "nothub";
+    repo = "mrpack-install";
+    tag = "v${version}";
+    hash = "sha256-mTAXFK97t10imdICpg0UI4YLF744oscJqoOIBG5GEkc=";
+  };
+
+  vendorHash = "sha256-az+NpP/hCIq2IfO8Bmn/qG3JVypeDljJ0jWg6yT6hks=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/nothub/mrpack-install/buildinfo.version=${version}"
+    "-X github.com/nothub/mrpack-install/buildinfo.date=1970-01-01T00:00:00Z"
+  ];
+
+  checkFlags =
+    let
+      skippedTests = [
+        # Skip tests that require network access
+        "TestFetchMetadata"
+        "TestClient_VersionFromHash"
+        "TestClient_GetDependencies"
+        "TestClient_GetProjectVersions_Count"
+        "TestClient_GetVersion"
+        "TestClient_CheckProjectValidity_Slug"
+        "Test_GetProject_404"
+        "TestClient_GetProjects_Count"
+        "TestClient_GetProjectVersions_Filter_NoResults"
+        "Test_GetProject_Success"
+        "TestClient_CheckProjectValidity_Id"
+        "TestClient_GetLatestGameVersion"
+        "TestClient_GetProjectVersions_Filter_Results"
+        "TestClient_GetProjects_Slug"
+        "TestClient_GetVersions"
+        "TestGetPlayerUuid"
+      ];
+    in
+    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  postInstall =
+    let
+      mrpack-install = "${stdenv.hostPlatform.emulator buildPackages} $out/bin/mrpack-install";
+    in
+    lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) ''
+      installShellCompletion --cmd mrpack-install \
+        --bash <(${mrpack-install} completion bash) \
+        --fish <(${mrpack-install} completion fish) \
+        --zsh <(${mrpack-install} completion zsh)
+    '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI application for installing Minecraft servers and Modrinth modpacks";
+    homepage = "https://github.com/nothub/mrpack-install";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ encode42 ];
+    mainProgram = "mrpack-install";
+  };
+}
