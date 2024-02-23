From: "oluceps" <i@oluceps.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clash-meta: 1.16.0 -> 1.18.1
Date: Fri, 23 Feb 2024 12:18:18 +0000
Message-ID: <290873.patch.b16061a47095@nixpkgs.nixlore.dev>
In-Reply-To: <290873@nixpkgs.nixlore.dev>
References: <290873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290873/commits/b16061a4709510636cc4aad797c37271f186c12e
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clash-meta/package.nix       | 45 ++++++++++++++++++++
 pkgs/tools/networking/clash-meta/default.nix | 45 --------------------
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 45 insertions(+), 47 deletions(-)
 create mode 100644 pkgs/by-name/cl/clash-meta/package.nix
 delete mode 100644 pkgs/tools/networking/clash-meta/default.nix

diff --git a/pkgs/by-name/cl/clash-meta/package.nix b/pkgs/by-name/cl/clash-meta/package.nix
new file mode 100644
index 000000000000..5ebb461a595b
--- /dev/null
+++ b/pkgs/by-name/cl/clash-meta/package.nix
@@ -0,0 +1,45 @@
+{ lib
+, fetchFromGitHub
+, buildGoModule
+}:
+
+buildGoModule rec {
+  pname = "clash-meta";
+  version = "1.18.1";
+
+  src = fetchFromGitHub {
+    owner = "MetaCubeX";
+    repo = "mihomo";
+    rev = "v${version}";
+    hash = "sha256-ezOkDrpytZQdc+Txe4eUyuWY6oipn9jIrmu7aO8lNlQ=";
+  };
+
+  vendorHash = "sha256-tvPR5kAta4MlMTwjfxwVOacRr2nVpfalbN08mfxml64=";
+
+  excludedPackages = [ "./test" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/metacubex/mihomo/constant.Version=${version}"
+  ];
+
+  tags = [
+    "with_gvisor"
+  ];
+
+  # network required
+  doCheck = false;
+
+  postInstall = ''
+    mv $out/bin/mihomo $out/bin/clash-meta
+  '';
+
+  meta = with lib; {
+    description = "A rule-based tunnel in Go. Present named mihomo";
+    homepage = "https://github.com/MetaCubeX/mihomo";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ oluceps ];
+    mainProgram = "clash-meta";
+  };
+}
diff --git a/pkgs/tools/networking/clash-meta/default.nix b/pkgs/tools/networking/clash-meta/default.nix
deleted file mode 100644
index 2ec32960d7fa..000000000000
--- a/pkgs/tools/networking/clash-meta/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{ lib
-, fetchFromGitHub
-, buildGoModule
-}:
-buildGoModule rec {
-  pname = "clash-meta";
-  version = "1.16.0";
-
-  src = fetchFromGitHub {
-    owner = "MetaCubeX";
-    repo = "Clash.Meta";
-    rev = "v${version}";
-    hash = "sha256-ORyjCYf2OPrSt/juiBk0Gf2Az4XoZipKBWWFXf8nIqE=";
-  };
-
-  vendorHash = "sha256-ySCmHLuMTCxBcAYo7YD8zOpUAa90PQmeLLt+uOn40Pk=";
-
-  # Do not build testing suit
-  excludedPackages = [ "./test" ];
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X github.com/Dreamacro/clash/constant.Version=${version}"
-  ];
-
-  tags = [
-    "with_gvisor"
-  ];
-
-  # network required
-  doCheck = false;
-
-  postInstall = ''
-    mv $out/bin/clash $out/bin/clash-meta
-  '';
-
-  meta = with lib; {
-    description = "Another Clash Kernel";
-    homepage = "https://github.com/MetaCubeX/Clash.Meta";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ oluceps ];
-    mainProgram = "clash-meta";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ed729a17982f..4af99a0f2fae 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4718,8 +4718,6 @@ with pkgs;
 
   clash-geoip = callPackage ../data/misc/clash-geoip { };
 
-  clash-meta = callPackage ../tools/networking/clash-meta { };
-
   clash-verge = callPackage ../applications/networking/clash-verge { };
 
   clevercsv = with python3Packages; toPythonApplication clevercsv;
