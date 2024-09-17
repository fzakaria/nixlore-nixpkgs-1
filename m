From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] thanos: migrate to pkgs/by-name, format with nixfmt-rfc-style
Date: Tue, 17 Sep 2024 20:07:18 +0000
Message-ID: <342625.patch.2b2c6eb3fca1@nixpkgs.nixlore.dev>
In-Reply-To: <342625@nixpkgs.nixlore.dev>
References: <342625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342625/commits/2b2c6eb3fca157cea423b1f2cefa622c56906d62
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thanos/package.nix         | 64 ++++++++++++++++++++++
 pkgs/servers/monitoring/thanos/default.nix | 56 -------------------
 pkgs/top-level/all-packages.nix            |  2 -
 3 files changed, 64 insertions(+), 58 deletions(-)
 create mode 100644 pkgs/by-name/th/thanos/package.nix
 delete mode 100644 pkgs/servers/monitoring/thanos/default.nix

diff --git a/pkgs/by-name/th/thanos/package.nix b/pkgs/by-name/th/thanos/package.nix
new file mode 100644
index 000000000000..4842cb0a7d42
--- /dev/null
+++ b/pkgs/by-name/th/thanos/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  go,
+  nix-update-script,
+  nixosTests,
+  testers,
+  thanos,
+}:
+
+buildGoModule rec {
+  pname = "thanos";
+  version = "0.36.1";
+
+  src = fetchFromGitHub {
+    owner = "thanos-io";
+    repo = "thanos";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-Zcc860kQkVP1DPyadBoalhcvwh5HF9CgQyjzWRdeXt0=";
+  };
+
+  vendorHash = "sha256-d+jHGmCfx9Ffm5pajm1RvKnMea99JswL0I8nmILXN50=";
+
+  subPackages = "cmd/thanos";
+
+  ldflags =
+    let
+      t = "github.com/prometheus/common/version";
+    in
+    [
+      "-X ${t}.Version=${version}"
+      "-X ${t}.Revision=unknown"
+      "-X ${t}.Branch=unknown"
+      "-X ${t}.BuildUser=nix@nixpkgs"
+      "-X ${t}.BuildDate=unknown"
+      "-X ${t}.GoVersion=${lib.getVersion go}"
+    ];
+
+  doCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = {
+      inherit (nixosTests) thanos;
+      version = testers.testVersion {
+        command = "thanos --version";
+        package = thanos;
+      };
+    };
+  };
+
+  meta = with lib; {
+    description = "Highly available Prometheus setup with long term storage capabilities";
+    homepage = "https://github.com/thanos-io/thanos";
+    changelog = "https://github.com/thanos-io/thanos/releases/tag/v${version}";
+    license = licenses.asl20;
+    mainProgram = "thanos";
+    maintainers = with maintainers; [
+      basvandijk
+      anthonyroussel
+    ];
+  };
+}
diff --git a/pkgs/servers/monitoring/thanos/default.nix b/pkgs/servers/monitoring/thanos/default.nix
deleted file mode 100644
index b0f1ca4f6a3d..000000000000
--- a/pkgs/servers/monitoring/thanos/default.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{ lib
-, buildGoModule
-, fetchFromGitHub
-, go
-, nix-update-script
-, nixosTests
-, testers
-, thanos
-}:
-
-buildGoModule rec {
-  pname = "thanos";
-  version = "0.36.1";
-
-  src = fetchFromGitHub {
-    owner = "thanos-io";
-    repo = "thanos";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-Zcc860kQkVP1DPyadBoalhcvwh5HF9CgQyjzWRdeXt0=";
-  };
-
-  vendorHash = "sha256-d+jHGmCfx9Ffm5pajm1RvKnMea99JswL0I8nmILXN50=";
-
-  doCheck = true;
-
-  subPackages = "cmd/thanos";
-
-  ldflags = let t = "github.com/prometheus/common/version"; in [
-    "-X ${t}.Version=${version}"
-    "-X ${t}.Revision=unknown"
-    "-X ${t}.Branch=unknown"
-    "-X ${t}.BuildUser=nix@nixpkgs"
-    "-X ${t}.BuildDate=unknown"
-    "-X ${t}.GoVersion=${lib.getVersion go}"
-  ];
-
-  passthru = {
-    updateScript = nix-update-script { };
-    tests = {
-      inherit (nixosTests) thanos;
-      version = testers.testVersion {
-        command = "thanos --version";
-        package = thanos;
-      };
-    };
-  };
-
-  meta = with lib; {
-    description = "Highly available Prometheus setup with long term storage capabilities";
-    homepage = "https://github.com/thanos-io/thanos";
-    changelog = "https://github.com/thanos-io/thanos/releases/tag/v${version}";
-    license = licenses.asl20;
-    mainProgram = "thanos";
-    maintainers = with maintainers; [ basvandijk anthonyroussel ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 96f0ba831f9a..be0b06563647 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25525,8 +25525,6 @@ with pkgs;
 
   tailspin = callPackage ../tools/misc/tailspin { };
 
-  thanos = callPackage ../servers/monitoring/thanos { };
-
   trafficserver = callPackage ../servers/http/trafficserver { };
 
   inherit (callPackages ../servers/http/tomcat { })
