From: "Pete Erickson" <pete@opaque.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steampipePackages.steampipe-plugin-kubernetes: init at 0.29.0
Date: Fri, 01 Nov 2024 03:32:59 +0000
Message-ID: <352780.patch.37a6f3f1ae1b@nixpkgs.nixlore.dev>
In-Reply-To: <352780@nixpkgs.nixlore.dev>
References: <352780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352780/commits/37a6f3f1ae1b628e8ba4f1966e87a1b26ca2df7d
X-GitHub-Login: PeteE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/misc/steampipe-packages/default.nix |  1 +
 .../steampipe-plugin-kubernetes/default.nix   | 51 +++++++++++++++++++
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/tools/misc/steampipe-packages/steampipe-plugin-kubernetes/default.nix

diff --git a/pkgs/tools/misc/steampipe-packages/default.nix b/pkgs/tools/misc/steampipe-packages/default.nix
index b7cb46247435..54dd341f534c 100644
--- a/pkgs/tools/misc/steampipe-packages/default.nix
+++ b/pkgs/tools/misc/steampipe-packages/default.nix
@@ -4,4 +4,5 @@
   steampipe-plugin-aws = callPackage ./steampipe-plugin-aws { };
   steampipe-plugin-azure = callPackage ./steampipe-plugin-azure { };
   steampipe-plugin-github = callPackage ./steampipe-plugin-github { };
+  steampipe-plugin-kubernetes = callPackage ./steampipe-plugin-kubernetes { };
 }
diff --git a/pkgs/tools/misc/steampipe-packages/steampipe-plugin-kubernetes/default.nix b/pkgs/tools/misc/steampipe-packages/steampipe-plugin-kubernetes/default.nix
new file mode 100644
index 000000000000..88362b9e4d18
--- /dev/null
+++ b/pkgs/tools/misc/steampipe-packages/steampipe-plugin-kubernetes/default.nix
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
+  pname = "steampipe-plugin-kubernetes";
+  version = "0.29.0";
+
+  src = fetchFromGitHub {
+    owner = "turbot";
+    repo = "steampipe-plugin-kubernetes";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-EhFCzLHmny2on9EGOEHApkJf+AhU0Bg6FAm2IBLxDZ8=";
+  };
+
+  vendorHash = "sha256-oxOLCD5n4Cjdc9Mt2kyec+SBsJWHmwYIyYs9tJPkxcI=";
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
+    cp $GOPATH/bin/steampipe-plugin-kubernetes $out/steampipe-plugin-kubernetes.plugin
+    cp -R docs $out/.
+    cp -R config $out/.
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/turbot/steampipe-plugin-kubernetes/blob/v${version}/CHANGELOG.md";
+    description = "Kubernetes Plugin for Steampipe";
+    homepage = "https://github.com/turbot/steampipe-plugin-kubernetes";
+    license = lib.licenses.asl20;
+    longDescription = "Use SQL to instantly query Kubernetes API resources";
+    maintainers = with lib.maintainers; [ petee ];
+    platforms = steampipe.meta.platforms;
+  };
+}
