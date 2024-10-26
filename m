From: "Pete Erickson" <pete@opaque.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] steampipePackages.steampipe-plugins-azure: init at 1.0.0
Date: Sat, 26 Oct 2024 00:16:45 +0000
Message-ID: <351309.patch.de2f9ce743b2@nixpkgs.nixlore.dev>
In-Reply-To: <351309@nixpkgs.nixlore.dev>
References: <351309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351309/commits/de2f9ce743b22e82f6ac05b2dc8862c07a17f4a4
X-GitHub-Login: fbettag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/misc/steampipe-packages/default.nix |  1 +
 .../steampipe-plugin-azure/default.nix        | 51 +++++++++++++++++++
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/tools/misc/steampipe-packages/steampipe-plugin-azure/default.nix

diff --git a/pkgs/tools/misc/steampipe-packages/default.nix b/pkgs/tools/misc/steampipe-packages/default.nix
index 4e20b6abbcae..b7cb46247435 100644
--- a/pkgs/tools/misc/steampipe-packages/default.nix
+++ b/pkgs/tools/misc/steampipe-packages/default.nix
@@ -2,5 +2,6 @@
 
 {
   steampipe-plugin-aws = callPackage ./steampipe-plugin-aws { };
+  steampipe-plugin-azure = callPackage ./steampipe-plugin-azure { };
   steampipe-plugin-github = callPackage ./steampipe-plugin-github { };
 }
diff --git a/pkgs/tools/misc/steampipe-packages/steampipe-plugin-azure/default.nix b/pkgs/tools/misc/steampipe-packages/steampipe-plugin-azure/default.nix
new file mode 100644
index 000000000000..413329e7874d
--- /dev/null
+++ b/pkgs/tools/misc/steampipe-packages/steampipe-plugin-azure/default.nix
@@ -0,0 +1,51 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  steampipe,
+}:
+
+buildGoModule rec {
+  pname = "steampipe-plugin-azure";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "turbot";
+    repo = "steampipe-plugin-azure";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-tIAVYZ+gZnvUJPDYP1WqZb7kAZ1f0YXJ4VWy2Cw2QMo=";
+  };
+
+  vendorHash = "sha256-M97SnuWVB7Xw2xXRLBiGCWgATZCYh0BoV4bzhF57x5o=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  doCheck = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp $GOPATH/bin/steampipe-plugin-azure $out/steampipe-plugin-azure.plugin
+    cp -R docs $out/.
+    cp -R config $out/.
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/turbot/steampipe-plugin-azure/blob/v${version}/CHANGELOG.md";
+    description = "Azure Plugin for Steampipe";
+    homepage = "https://github.com/turbot/steampipe-plugin-azure";
+    license = lib.licenses.apsl20;
+    longDescription = "Use SQL to instantly query Azure resources across regions and subscriptions.";
+    maintainers = with lib.maintainers; [ petee ];
+    platforms = steampipe.meta.platforms;
+  };
+}
