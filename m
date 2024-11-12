From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] okms-cli: init at 0.1.2
Date: Tue, 12 Nov 2024 17:23:43 +0000
Message-ID: <355475.patch.d6aa244edf62@nixpkgs.nixlore.dev>
In-Reply-To: <355475@nixpkgs.nixlore.dev>
References: <355475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355475/commits/d6aa244edf624e998ef76952eb34cd2510e0e183
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ovh/okms-cli
---
 pkgs/by-name/ok/okms-cli/package.nix | 47 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  4 +++
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/ok/okms-cli/package.nix

diff --git a/pkgs/by-name/ok/okms-cli/package.nix b/pkgs/by-name/ok/okms-cli/package.nix
new file mode 100644
index 000000000000..8d452fe49229
--- /dev/null
+++ b/pkgs/by-name/ok/okms-cli/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  okms-cli,
+  testers,
+}:
+
+buildGoModule rec {
+  pname = "okms-cli";
+  version = "0.1.2";
+
+  src = fetchFromGitHub {
+    owner = "ovh";
+    repo = "okms-cli";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-We1Aq9dOzEa7M6tG8kiVGfWhXfkpdZaJsJ5MCM/HZL4=";
+  };
+
+  vendorHash = "sha256-DyIqsvqTi6Yq8MADty/iSiDLgdd2vP/IDyCOm0yaQzk=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${version}"
+    "-X main.commit=${src.rev}"
+    "-X main.date=unknown"
+  ];
+
+  passthru = {
+    tests.version = testers.testVersion {
+      package = okms-cli;
+      command = "okms version";
+    };
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    homepage = "https://github.com/ovh/okms-cli";
+    changelog = "https://github.com/ovh/okms-cli/releases/tag/v${version}";
+    description = "Command Line Interface to interact with your OVHcloud KMS services";
+    mainProgram = "okms";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.anthonyroussel ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f18340107d60..603781a92f64 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15410,6 +15410,10 @@ with pkgs;
   obs-studio-plugins = recurseIntoAttrs (callPackage ../applications/video/obs-studio/plugins {});
   wrapOBS = callPackage ../applications/video/obs-studio/wrapper.nix { };
 
+  okms-cli = callPackage ../by-name/ok/okms-cli/package.nix {
+    buildGoModule = buildGo123Module;
+  };
+
   omegat = callPackage ../applications/misc/omegat.nix { };
 
   inherit (callPackage ../applications/networking/onionshare { }) onionshare onionshare-gui;
