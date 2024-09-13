From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] telegraf: move to pkgs/by-name
Date: Fri, 13 Sep 2024 07:23:42 +0000
Message-ID: <341515.patch.45bbdb9f5146@nixpkgs.nixlore.dev>
In-Reply-To: <341515@nixpkgs.nixlore.dev>
References: <341515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341515/commits/45bbdb9f51461c5998fa4a418a211f0816075c5a
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/telegraf/package.nix         | 49 ++++++++++++++++++++
 pkgs/servers/monitoring/telegraf/default.nix | 49 --------------------
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 49 insertions(+), 51 deletions(-)
 create mode 100644 pkgs/by-name/te/telegraf/package.nix
 delete mode 100644 pkgs/servers/monitoring/telegraf/default.nix

diff --git a/pkgs/by-name/te/telegraf/package.nix b/pkgs/by-name/te/telegraf/package.nix
new file mode 100644
index 000000000000..d2291890d8b6
--- /dev/null
+++ b/pkgs/by-name/te/telegraf/package.nix
@@ -0,0 +1,49 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, nixosTests
+, stdenv
+, testers
+, telegraf
+}:
+
+buildGoModule rec {
+  pname = "telegraf";
+  version = "1.31.3";
+
+  subPackages = [ "cmd/telegraf" ];
+
+  src = fetchFromGitHub {
+    owner = "influxdata";
+    repo = "telegraf";
+    rev = "v${version}";
+    hash = "sha256-J5jIyrxG2cLEu909/fcPQCo+xUlW6VAoge5atCrW4HY=";
+  };
+
+  vendorHash = "sha256-lxLFUKOFg7HAjgZIVACW6VlWLgCeZX38SNRsjxc9D7g=";
+  proxyVendor = true;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/influxdata/telegraf/internal.Commit=${src.rev}"
+    "-X=github.com/influxdata/telegraf/internal.Version=${version}"
+  ];
+
+  passthru.tests = {
+    version = testers.testVersion {
+      package = telegraf;
+    };
+  } // lib.optionalAttrs stdenv.isLinux {
+    inherit (nixosTests) telegraf;
+  };
+
+  meta = with lib; {
+    description = "Plugin-driven server agent for collecting & reporting metrics";
+    mainProgram = "telegraf";
+    homepage = "https://www.influxdata.com/time-series-platform/telegraf/";
+    changelog = "https://github.com/influxdata/telegraf/blob/${src.rev}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ mic92 roblabla timstott zowoq ];
+  };
+}
diff --git a/pkgs/servers/monitoring/telegraf/default.nix b/pkgs/servers/monitoring/telegraf/default.nix
deleted file mode 100644
index d2291890d8b6..000000000000
--- a/pkgs/servers/monitoring/telegraf/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{ lib
-, buildGoModule
-, fetchFromGitHub
-, nixosTests
-, stdenv
-, testers
-, telegraf
-}:
-
-buildGoModule rec {
-  pname = "telegraf";
-  version = "1.31.3";
-
-  subPackages = [ "cmd/telegraf" ];
-
-  src = fetchFromGitHub {
-    owner = "influxdata";
-    repo = "telegraf";
-    rev = "v${version}";
-    hash = "sha256-J5jIyrxG2cLEu909/fcPQCo+xUlW6VAoge5atCrW4HY=";
-  };
-
-  vendorHash = "sha256-lxLFUKOFg7HAjgZIVACW6VlWLgCeZX38SNRsjxc9D7g=";
-  proxyVendor = true;
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X=github.com/influxdata/telegraf/internal.Commit=${src.rev}"
-    "-X=github.com/influxdata/telegraf/internal.Version=${version}"
-  ];
-
-  passthru.tests = {
-    version = testers.testVersion {
-      package = telegraf;
-    };
-  } // lib.optionalAttrs stdenv.isLinux {
-    inherit (nixosTests) telegraf;
-  };
-
-  meta = with lib; {
-    description = "Plugin-driven server agent for collecting & reporting metrics";
-    mainProgram = "telegraf";
-    homepage = "https://www.influxdata.com/time-series-platform/telegraf/";
-    changelog = "https://github.com/influxdata/telegraf/blob/${src.rev}/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = with maintainers; [ mic92 roblabla timstott zowoq ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e9736d1ec8d3..da604fd83ae5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13031,8 +13031,6 @@ with pkgs;
 
   teip = callPackage ../tools/text/teip { };
 
-  telegraf = callPackage ../servers/monitoring/telegraf { };
-
   inherit (callPackages ../servers/teleport {
     inherit (darwin.apple_sdk.frameworks) CoreFoundation Security AppKit;
   }) teleport_14 teleport_15 teleport_16 teleport;
