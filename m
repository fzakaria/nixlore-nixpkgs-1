From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] elasticsearch-curator: move to by-name
Date: Sun, 24 Mar 2024 11:07:42 +0000
Message-ID: <298600.patch.2ac8d67212c4@nixpkgs.nixlore.dev>
In-Reply-To: <298600@nixpkgs.nixlore.dev>
References: <298600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298600/commits/2ac8d67212c46e60f8383bed96a107c9cd309e48
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../el/elasticsearch-curator/package.nix      | 100 ++++++++++++++++++
 .../admin/elasticsearch-curator/default.nix   | 100 ------------------
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 100 insertions(+), 102 deletions(-)
 create mode 100644 pkgs/by-name/el/elasticsearch-curator/package.nix
 delete mode 100644 pkgs/tools/admin/elasticsearch-curator/default.nix

diff --git a/pkgs/by-name/el/elasticsearch-curator/package.nix b/pkgs/by-name/el/elasticsearch-curator/package.nix
new file mode 100644
index 000000000000..3e12c03cbece
--- /dev/null
+++ b/pkgs/by-name/el/elasticsearch-curator/package.nix
@@ -0,0 +1,100 @@
+{ lib
+, elasticsearch-curator
+, fetchFromGitHub
+, nix-update-script
+, python3
+, testers
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "elasticsearch-curator";
+  version = "8.0.12";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "elastic";
+    repo = "curator";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-CU/8l5607eKodcdpMKu0Wdlg+K6YnFX6uoDju12NDR0=";
+  };
+
+  build-system = with python3.pkgs; [
+    hatchling
+  ];
+
+  dependencies = with python3.pkgs; [
+    certifi
+    click
+    ecs-logging
+    elasticsearch8
+    es-client
+    pyyaml
+    six
+    voluptuous
+  ];
+
+  nativeCheckInputs = with python3.pkgs; [
+    requests
+    pytestCheckHook
+  ];
+
+  disabledTestPaths = [
+    # Test requires running elasticsearch
+    "tests/integration/test_alias.py"
+    "tests/integration/test_allocation.py"
+    "tests/integration/test_cli.py"
+    "tests/integration/test_close.py"
+    "tests/integration/test_clusterrouting.py"
+    "tests/integration/test_count_pattern.py"
+    "tests/integration/test_create_index.py"
+    "tests/integration/test_datemath.py"
+    "tests/integration/test_delete_indices.py"
+    "tests/integration/test_delete_snapshots.py"
+    "tests/integration/test_delete_snapshots.py"
+    "tests/integration/test_es_repo_mgr.py"
+    "tests/integration/test_forcemerge.py"
+    "tests/integration/test_integrations.py"
+    "tests/integration/test_open.py"
+    "tests/integration/test_reindex.py"
+    "tests/integration/test_replicas.py"
+    "tests/integration/test_restore.py"
+    "tests/integration/test_rollover.py"
+    "tests/integration/test_shrink.py"
+    "tests/integration/test_snapshot.py"
+  ];
+
+  disabledTests = [
+    # Test require access network
+    "test_api_key_not_set"
+    "test_api_key_set"
+  ];
+
+  passthru = {
+    tests.version = testers.testVersion {
+      package = elasticsearch-curator;
+      command = "${lib.getExe elasticsearch-curator} --version";
+    };
+    updateScript = nix-update-script { };
+  };
+
+  meta = with lib; {
+    description = "Curate, or manage, your Elasticsearch indices and snapshots";
+    homepage = "https://github.com/elastic/curator";
+    changelog = "https://github.com/elastic/curator/releases/tag/v${version}";
+    license = licenses.asl20;
+    longDescription = ''
+      Elasticsearch Curator helps you curate, or manage, your Elasticsearch
+      indices and snapshots by:
+
+      * Obtaining the full list of indices (or snapshots) from the cluster, as the
+        actionable list
+
+      * Iterate through a list of user-defined filters to progressively remove
+        indices (or snapshots) from this actionable list as needed.
+
+      * Perform various actions on the items which remain in the actionable list.
+    '';
+    mainProgram = "curator";
+    maintainers = with maintainers; [ basvandijk ];
+  };
+}
diff --git a/pkgs/tools/admin/elasticsearch-curator/default.nix b/pkgs/tools/admin/elasticsearch-curator/default.nix
deleted file mode 100644
index 3e12c03cbece..000000000000
--- a/pkgs/tools/admin/elasticsearch-curator/default.nix
+++ /dev/null
@@ -1,100 +0,0 @@
-{ lib
-, elasticsearch-curator
-, fetchFromGitHub
-, nix-update-script
-, python3
-, testers
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "elasticsearch-curator";
-  version = "8.0.12";
-  format = "pyproject";
-
-  src = fetchFromGitHub {
-    owner = "elastic";
-    repo = "curator";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-CU/8l5607eKodcdpMKu0Wdlg+K6YnFX6uoDju12NDR0=";
-  };
-
-  build-system = with python3.pkgs; [
-    hatchling
-  ];
-
-  dependencies = with python3.pkgs; [
-    certifi
-    click
-    ecs-logging
-    elasticsearch8
-    es-client
-    pyyaml
-    six
-    voluptuous
-  ];
-
-  nativeCheckInputs = with python3.pkgs; [
-    requests
-    pytestCheckHook
-  ];
-
-  disabledTestPaths = [
-    # Test requires running elasticsearch
-    "tests/integration/test_alias.py"
-    "tests/integration/test_allocation.py"
-    "tests/integration/test_cli.py"
-    "tests/integration/test_close.py"
-    "tests/integration/test_clusterrouting.py"
-    "tests/integration/test_count_pattern.py"
-    "tests/integration/test_create_index.py"
-    "tests/integration/test_datemath.py"
-    "tests/integration/test_delete_indices.py"
-    "tests/integration/test_delete_snapshots.py"
-    "tests/integration/test_delete_snapshots.py"
-    "tests/integration/test_es_repo_mgr.py"
-    "tests/integration/test_forcemerge.py"
-    "tests/integration/test_integrations.py"
-    "tests/integration/test_open.py"
-    "tests/integration/test_reindex.py"
-    "tests/integration/test_replicas.py"
-    "tests/integration/test_restore.py"
-    "tests/integration/test_rollover.py"
-    "tests/integration/test_shrink.py"
-    "tests/integration/test_snapshot.py"
-  ];
-
-  disabledTests = [
-    # Test require access network
-    "test_api_key_not_set"
-    "test_api_key_set"
-  ];
-
-  passthru = {
-    tests.version = testers.testVersion {
-      package = elasticsearch-curator;
-      command = "${lib.getExe elasticsearch-curator} --version";
-    };
-    updateScript = nix-update-script { };
-  };
-
-  meta = with lib; {
-    description = "Curate, or manage, your Elasticsearch indices and snapshots";
-    homepage = "https://github.com/elastic/curator";
-    changelog = "https://github.com/elastic/curator/releases/tag/v${version}";
-    license = licenses.asl20;
-    longDescription = ''
-      Elasticsearch Curator helps you curate, or manage, your Elasticsearch
-      indices and snapshots by:
-
-      * Obtaining the full list of indices (or snapshots) from the cluster, as the
-        actionable list
-
-      * Iterate through a list of user-defined filters to progressively remove
-        indices (or snapshots) from this actionable list as needed.
-
-      * Perform various actions on the items which remain in the actionable list.
-    '';
-    mainProgram = "curator";
-    maintainers = with maintainers; [ basvandijk ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0ba4229909c3..c0d49b6f631f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7877,8 +7877,6 @@ with pkgs;
     callPackage ../servers/search/elasticsearch/plugins.nix {}
   );
 
-  elasticsearch-curator = callPackage ../tools/admin/elasticsearch-curator { };
-
   embree = callPackage ../development/libraries/embree { };
   embree2 = callPackage ../development/libraries/embree/2.x.nix { };
 
