From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] corerad: move to pkgs/by-name
Date: Tue, 08 Oct 2024 13:17:21 +0000
Message-ID: <347280.patch.664765284f88@nixpkgs.nixlore.dev>
In-Reply-To: <347280@nixpkgs.nixlore.dev>
References: <347280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347280/commits/664765284f883f4f7e38197f1312dc535ce0f702
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/corerad/package.nix       | 39 +++++++++++++++++++++++
 pkgs/tools/networking/corerad/default.nix | 39 -----------------------
 pkgs/top-level/all-packages.nix           |  2 --
 3 files changed, 39 insertions(+), 41 deletions(-)
 create mode 100644 pkgs/by-name/co/corerad/package.nix
 delete mode 100644 pkgs/tools/networking/corerad/default.nix

diff --git a/pkgs/by-name/co/corerad/package.nix b/pkgs/by-name/co/corerad/package.nix
new file mode 100644
index 000000000000..b0a65f59189c
--- /dev/null
+++ b/pkgs/by-name/co/corerad/package.nix
@@ -0,0 +1,39 @@
+{ lib, buildGoModule, fetchFromGitHub, nixosTests, gitUpdater }:
+
+buildGoModule rec {
+  pname = "corerad";
+  version = "1.3.1";
+
+  src = fetchFromGitHub {
+    owner = "mdlayher";
+    repo = "corerad";
+    rev = "v${version}";
+    hash = "sha256-tVK4chDV26vpuTaqVWe498j8ijZN2OOhe97LLE+xK9Y=";
+  };
+
+  vendorHash = "sha256-cmfRN7mU99TBtYmCsuHzliYqdfUHzDOFvKbnTZJqhLg=";
+
+  # Since the tarball pulled from GitHub doesn't contain git tag information,
+  # we fetch the expected tag's timestamp from a file in the root of the
+  # repository.
+  preBuild = ''
+    ldflags+=" -X github.com/mdlayher/corerad/internal/build.linkVersion=v${version}"
+    ldflags+=" -X github.com/mdlayher/corerad/internal/build.linkTimestamp=$(<.gittagtime)"
+  '';
+
+  passthru = {
+    updateScript = gitUpdater { rev-prefix = "v"; };
+    tests = {
+      inherit (nixosTests) corerad;
+    };
+  };
+
+  meta = with lib; {
+    homepage = "https://github.com/mdlayher/corerad";
+    description = "Extensible and observable IPv6 NDP RA daemon";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ mdlayher jmbaur ];
+    platforms = platforms.linux;
+    mainProgram = "corerad";
+  };
+}
diff --git a/pkgs/tools/networking/corerad/default.nix b/pkgs/tools/networking/corerad/default.nix
deleted file mode 100644
index b0a65f59189c..000000000000
--- a/pkgs/tools/networking/corerad/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub, nixosTests, gitUpdater }:
-
-buildGoModule rec {
-  pname = "corerad";
-  version = "1.3.1";
-
-  src = fetchFromGitHub {
-    owner = "mdlayher";
-    repo = "corerad";
-    rev = "v${version}";
-    hash = "sha256-tVK4chDV26vpuTaqVWe498j8ijZN2OOhe97LLE+xK9Y=";
-  };
-
-  vendorHash = "sha256-cmfRN7mU99TBtYmCsuHzliYqdfUHzDOFvKbnTZJqhLg=";
-
-  # Since the tarball pulled from GitHub doesn't contain git tag information,
-  # we fetch the expected tag's timestamp from a file in the root of the
-  # repository.
-  preBuild = ''
-    ldflags+=" -X github.com/mdlayher/corerad/internal/build.linkVersion=v${version}"
-    ldflags+=" -X github.com/mdlayher/corerad/internal/build.linkTimestamp=$(<.gittagtime)"
-  '';
-
-  passthru = {
-    updateScript = gitUpdater { rev-prefix = "v"; };
-    tests = {
-      inherit (nixosTests) corerad;
-    };
-  };
-
-  meta = with lib; {
-    homepage = "https://github.com/mdlayher/corerad";
-    description = "Extensible and observable IPv6 NDP RA daemon";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ mdlayher jmbaur ];
-    platforms = platforms.linux;
-    mainProgram = "corerad";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 787f20384e3c..0901cf3c9535 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25566,8 +25566,6 @@ with pkgs;
 
   coredns = callPackage ../servers/dns/coredns { };
 
-  corerad = callPackage ../tools/networking/corerad { };
-
   cpufrequtils = callPackage ../os-specific/linux/cpufrequtils { };
 
   cpupower-gui = python3Packages.callPackage ../os-specific/linux/cpupower-gui {
