From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cnspec: move to pkgs/by-name
Date: Fri, 06 Jun 2025 15:10:45 +0000
Message-ID: <414542.patch.0fb2cd5d8305@nixpkgs.nixlore.dev>
In-Reply-To: <414542@nixpkgs.nixlore.dev>
References: <414542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414542/commits/0fb2cd5d830500c4cd0c01282b50be9536576b0e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cn/cnspec/package.nix     | 40 ++++++++++++++++++++++++++
 pkgs/tools/security/cnspec/default.nix | 40 --------------------------
 pkgs/top-level/all-packages.nix        |  4 ---
 3 files changed, 40 insertions(+), 44 deletions(-)
 create mode 100644 pkgs/by-name/cn/cnspec/package.nix
 delete mode 100644 pkgs/tools/security/cnspec/default.nix

diff --git a/pkgs/by-name/cn/cnspec/package.nix b/pkgs/by-name/cn/cnspec/package.nix
new file mode 100644
index 000000000000..a8ac0d309e96
--- /dev/null
+++ b/pkgs/by-name/cn/cnspec/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "cnspec";
+  version = "11.53.2";
+
+  src = fetchFromGitHub {
+    owner = "mondoohq";
+    repo = "cnspec";
+    tag = "v${version}";
+    hash = "sha256-SYgtdIyqK3T5N6XcpjazdphwALOcReeNswVgR4K6/Pg=";
+  };
+
+  proxyVendor = true;
+
+  vendorHash = "sha256-sxAyJsVcBrwUX1w3Kr8Z451RINUPTwJPlmY/yeXSofk=";
+
+  subPackages = [ "apps/cnspec" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=go.mondoo.com/cnspec.Version=${version}"
+  ];
+
+  meta = with lib; {
+    description = "Open source, cloud-native security and policy project";
+    homepage = "https://github.com/mondoohq/cnspec";
+    changelog = "https://github.com/mondoohq/cnspec/releases/tag/v${version}";
+    license = licenses.bsl11;
+    maintainers = with maintainers; [
+      fab
+      mariuskimmina
+    ];
+  };
+}
diff --git a/pkgs/tools/security/cnspec/default.nix b/pkgs/tools/security/cnspec/default.nix
deleted file mode 100644
index a8ac0d309e96..000000000000
--- a/pkgs/tools/security/cnspec/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-
-buildGoModule rec {
-  pname = "cnspec";
-  version = "11.53.2";
-
-  src = fetchFromGitHub {
-    owner = "mondoohq";
-    repo = "cnspec";
-    tag = "v${version}";
-    hash = "sha256-SYgtdIyqK3T5N6XcpjazdphwALOcReeNswVgR4K6/Pg=";
-  };
-
-  proxyVendor = true;
-
-  vendorHash = "sha256-sxAyJsVcBrwUX1w3Kr8Z451RINUPTwJPlmY/yeXSofk=";
-
-  subPackages = [ "apps/cnspec" ];
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X=go.mondoo.com/cnspec.Version=${version}"
-  ];
-
-  meta = with lib; {
-    description = "Open source, cloud-native security and policy project";
-    homepage = "https://github.com/mondoohq/cnspec";
-    changelog = "https://github.com/mondoohq/cnspec/releases/tag/v${version}";
-    license = licenses.bsl11;
-    maintainers = with maintainers; [
-      fab
-      mariuskimmina
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 339dc8a399fe..ee5bc98d5ee9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11590,10 +11590,6 @@ with pkgs;
 
   breath-theme = libsForQt5.callPackage ../data/themes/breath-theme { };
 
-  cnspec = callPackage ../tools/security/cnspec {
-    buildGoModule = buildGo123Module;
-  };
-
   colloid-kde = libsForQt5.callPackage ../data/themes/colloid-kde { };
 
   dejavu_fonts = lowPrio (callPackage ../data/fonts/dejavu-fonts { });
