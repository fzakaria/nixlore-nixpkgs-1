From: "liyangau" <li.yang@konghq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deck: move to pkgs/by-name
Date: Tue, 24 Sep 2024 09:42:28 +0000
Message-ID: <344172.patch.78f07785d3fa@nixpkgs.nixlore.dev>
In-Reply-To: <344172@nixpkgs.nixlore.dev>
References: <344172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344172/commits/78f07785d3fad976e1805f1e660c559aaa238b07
X-GitHub-Login: liyangau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/deck/default.nix | 39 -------------------
 pkgs/by-name/de/deck/package.nix              | 39 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 39 insertions(+), 41 deletions(-)
 delete mode 100644 pkgs/applications/networking/deck/default.nix
 create mode 100644 pkgs/by-name/de/deck/package.nix

diff --git a/pkgs/applications/networking/deck/default.nix b/pkgs/applications/networking/deck/default.nix
deleted file mode 100644
index d93351657820..000000000000
--- a/pkgs/applications/networking/deck/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ buildGoModule, lib, installShellFiles, fetchFromGitHub }:
-
-buildGoModule rec {
-  pname = "deck";
-  version = "1.40.1";
-
-  src = fetchFromGitHub {
-    owner = "Kong";
-    repo = "deck";
-    rev = "v${version}";
-    hash = "sha256-wb7/g1g7gxKhZyK7GW+6aGwuD+Dkcdg2Zpc0JCxVPjM=";
-  };
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  CGO_ENABLED = 0;
-
-  ldflags = [
-    "-s -w -X github.com/kong/deck/cmd.VERSION=${version}"
-    "-X github.com/kong/deck/cmd.COMMIT=${src.rev}"
-  ];
-
-  proxyVendor = true; # darwin/linux hash mismatch
-  vendorHash = "sha256-8o3jXkhfRIGGPtw8ow+NyAYAuCJNrBlSyfdSI0pjvDQ=";
-
-  postInstall = ''
-    installShellCompletion --cmd deck \
-      --bash <($out/bin/deck completion bash) \
-      --fish <($out/bin/deck completion fish) \
-      --zsh <($out/bin/deck completion zsh)
-  '';
-
-  meta = with lib; {
-    description = "Configuration management and drift detection tool for Kong";
-    homepage = "https://github.com/Kong/deck";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ liyangau ];
-  };
-}
diff --git a/pkgs/by-name/de/deck/package.nix b/pkgs/by-name/de/deck/package.nix
new file mode 100644
index 000000000000..d93351657820
--- /dev/null
+++ b/pkgs/by-name/de/deck/package.nix
@@ -0,0 +1,39 @@
+{ buildGoModule, lib, installShellFiles, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "deck";
+  version = "1.40.1";
+
+  src = fetchFromGitHub {
+    owner = "Kong";
+    repo = "deck";
+    rev = "v${version}";
+    hash = "sha256-wb7/g1g7gxKhZyK7GW+6aGwuD+Dkcdg2Zpc0JCxVPjM=";
+  };
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s -w -X github.com/kong/deck/cmd.VERSION=${version}"
+    "-X github.com/kong/deck/cmd.COMMIT=${src.rev}"
+  ];
+
+  proxyVendor = true; # darwin/linux hash mismatch
+  vendorHash = "sha256-8o3jXkhfRIGGPtw8ow+NyAYAuCJNrBlSyfdSI0pjvDQ=";
+
+  postInstall = ''
+    installShellCompletion --cmd deck \
+      --bash <($out/bin/deck completion bash) \
+      --fish <($out/bin/deck completion fish) \
+      --zsh <($out/bin/deck completion zsh)
+  '';
+
+  meta = with lib; {
+    description = "Configuration management and drift detection tool for Kong";
+    homepage = "https://github.com/Kong/deck";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ liyangau ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2743dd522693..559096e26123 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4667,8 +4667,6 @@ with pkgs;
 
   dduper = callPackage ../tools/filesystems/dduper { };
 
-  deck = callPackage ../applications/networking/deck { };
-
   dedup = callPackage ../tools/backup/dedup { };
 
   deheader = callPackage ../development/tools/misc/deheader { };
