From: "PAEPCKE, Michael" <git@paepcke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-tibber-exporter: init at 3.10.0
Date: Fri, 28 Mar 2025 07:16:35 +0000
Message-ID: <393912.patch.d9ef5c53e38b@nixpkgs.nixlore.dev>
In-Reply-To: <393912@nixpkgs.nixlore.dev>
References: <393912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393912/commits/d9ef5c53e38b51da4896635cedb2a2d2ee80712c
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pr/prometheus-tibber-exporter/package.nix | 60 +++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/pr/prometheus-tibber-exporter/package.nix

diff --git a/pkgs/by-name/pr/prometheus-tibber-exporter/package.nix b/pkgs/by-name/pr/prometheus-tibber-exporter/package.nix
new file mode 100644
index 000000000000..7f17a0b70019
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-tibber-exporter/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "prometheus-tibber-exporter";
+  version = "3.10.0";
+
+  src = fetchFromGitHub {
+    owner = "terjesannum";
+    repo = "tibber-exporter";
+    tag = "tibber-exporter-${finalAttrs.version}";
+    hash = "sha256-Ndg2BxWdL5DKa2eHjY0rIdrfJ+SJlzvOUZDtWUBSR6g=";
+    leaveDotGit = true;
+    postFetch = ''
+      cd "$out"
+      date -u -d "@$(git log -1 --pretty=%ct)" "+%Y-%m-%dT%H:%M:%SZ" > $out/BUILD_COMMIT_DATE
+      find "$out" -name .git -print0 | xargs -0 rm -rf
+    '';
+  };
+
+  # do not use real BuildDate, but fixed imagenary (commit date) for binary reproducibility
+  preBuild = ''
+    ldflags+=" -X github.com/prometheus/common/version.BuildDate=$(cat BUILD_COMMIT_DATE)"
+  '';
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/prometheus/common/version.Version=${finalAttrs.version}"
+    "-X github.com/prometheus/common/version.Revision=${finalAttrs.src.rev}"
+    "-X github.com/prometheus/common/version.Branch=master"
+    "-X github.com/prometheus/common/version.BuildUser=nix@nixpkgs"
+  ];
+
+  vendorHash = "sha256-JTJTapsqBj0FO2Gcx8O1eWJf9hMbeWzjtO0HYcDdzQo=";
+
+  passthru.updateScript = nix-update-script { };
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  doInstallCheck = true;
+  versionCheckProgram = "${placeholder "out"}/bin/tibber-exporter";
+  versionCheckProgramArg = "--version";
+
+  meta = {
+    changelog = "https://github.com/terjesannum/tibber-exporter/releases/tag/tibber-exporter-${finalAttrs.version}";
+    homepage = "https://github.com/terjesannum/tibber-exporter";
+    description = "Prometheus exporter for tibber energy meter, pulse, watty and more";
+    license = lib.licenses.mit;
+    mainProgram = "tibber-exporter";
+    maintainers = with lib.maintainers; [ paepcke ];
+  };
+})
