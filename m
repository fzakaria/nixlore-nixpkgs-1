From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mimir: move to by-name
Date: Fri, 18 Oct 2024 14:11:44 +0000
Message-ID: <349544.patch.61290de65d00@nixpkgs.nixlore.dev>
In-Reply-To: <349544@nixpkgs.nixlore.dev>
References: <349544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349544/commits/61290de65d000c2933a386b8db228395fbaa4b1e
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mimir/package.nix         | 56 +++++++++++++++++++++++
 pkgs/servers/monitoring/mimir/default.nix | 56 -----------------------
 pkgs/top-level/all-packages.nix           |  2 -
 3 files changed, 56 insertions(+), 58 deletions(-)
 create mode 100644 pkgs/by-name/mi/mimir/package.nix
 delete mode 100644 pkgs/servers/monitoring/mimir/default.nix

diff --git a/pkgs/by-name/mi/mimir/package.nix b/pkgs/by-name/mi/mimir/package.nix
new file mode 100644
index 000000000000..521224bb7c22
--- /dev/null
+++ b/pkgs/by-name/mi/mimir/package.nix
@@ -0,0 +1,56 @@
+{ lib, buildGoModule, fetchFromGitHub, nixosTests, nix-update-script }:
+buildGoModule rec {
+  pname = "mimir";
+  version = "2.14.0";
+
+  src = fetchFromGitHub {
+    rev = "${pname}-${version}";
+    owner = "grafana";
+    repo = pname;
+    hash = "sha256-XALr755tFYaMnI913NCjwFPieedS00RXv4KhjXfOPfw=";
+  };
+
+  vendorHash = null;
+
+  subPackages = [
+    "cmd/mimir"
+    "cmd/mimirtool"
+  ] ++ (map (pathName: "tools/${pathName}") [
+    "compaction-planner"
+    "copyblocks"
+    "copyprefix"
+    "delete-objects"
+    "list-deduplicated-blocks"
+    "listblocks"
+    "markblocks"
+    "undelete-blocks"
+  ]);
+
+  passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [ "--version-regex" "mimir-([0-9.]+)" ];
+    };
+    tests = {
+      inherit (nixosTests) mimir;
+    };
+  };
+
+  ldflags =
+    let t = "github.com/grafana/mimir/pkg/util/version";
+    in [
+      ''-extldflags "-static"''
+      "-s"
+      "-w"
+      "-X ${t}.Version=${version}"
+      "-X ${t}.Revision=unknown"
+      "-X ${t}.Branch=unknown"
+    ];
+
+  meta = with lib; {
+    description =
+      "Grafana Mimir provides horizontally scalable, highly available, multi-tenant, long-term storage for Prometheus. ";
+    homepage = "https://github.com/grafana/mimir";
+    license = licenses.agpl3Only;
+    maintainers = with maintainers; [ happysalada bryanhonof ];
+  };
+}
diff --git a/pkgs/servers/monitoring/mimir/default.nix b/pkgs/servers/monitoring/mimir/default.nix
deleted file mode 100644
index 521224bb7c22..000000000000
--- a/pkgs/servers/monitoring/mimir/default.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub, nixosTests, nix-update-script }:
-buildGoModule rec {
-  pname = "mimir";
-  version = "2.14.0";
-
-  src = fetchFromGitHub {
-    rev = "${pname}-${version}";
-    owner = "grafana";
-    repo = pname;
-    hash = "sha256-XALr755tFYaMnI913NCjwFPieedS00RXv4KhjXfOPfw=";
-  };
-
-  vendorHash = null;
-
-  subPackages = [
-    "cmd/mimir"
-    "cmd/mimirtool"
-  ] ++ (map (pathName: "tools/${pathName}") [
-    "compaction-planner"
-    "copyblocks"
-    "copyprefix"
-    "delete-objects"
-    "list-deduplicated-blocks"
-    "listblocks"
-    "markblocks"
-    "undelete-blocks"
-  ]);
-
-  passthru = {
-    updateScript = nix-update-script {
-      extraArgs = [ "--version-regex" "mimir-([0-9.]+)" ];
-    };
-    tests = {
-      inherit (nixosTests) mimir;
-    };
-  };
-
-  ldflags =
-    let t = "github.com/grafana/mimir/pkg/util/version";
-    in [
-      ''-extldflags "-static"''
-      "-s"
-      "-w"
-      "-X ${t}.Version=${version}"
-      "-X ${t}.Revision=unknown"
-      "-X ${t}.Branch=unknown"
-    ];
-
-  meta = with lib; {
-    description =
-      "Grafana Mimir provides horizontally scalable, highly available, multi-tenant, long-term storage for Prometheus. ";
-    homepage = "https://github.com/grafana/mimir";
-    license = licenses.agpl3Only;
-    maintainers = with maintainers; [ happysalada bryanhonof ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c6e143b53a80..8dc337176a6e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24295,8 +24295,6 @@ with pkgs;
   grafana-loki = callPackage ../servers/monitoring/loki { };
   promtail = callPackage ../servers/monitoring/loki/promtail.nix { };
 
-  mimir = callPackage ../servers/monitoring/mimir { };
-
   phlare = callPackage ../servers/monitoring/phlare { };
 
   grafana-image-renderer = callPackage ../servers/monitoring/grafana-image-renderer { };
