From: "heph" <srht@mrkeebs.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plakar: init at 0.4.23-alpha
Date: Tue, 04 Feb 2025 16:44:28 +0000
Message-ID: <379376.patch.b8e70bc94338@nixpkgs.nixlore.dev>
In-Reply-To: <379376@nixpkgs.nixlore.dev>
References: <379376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379376/commits/b8e70bc94338b0eb39be3269db65081047186a43
X-GitHub-Login: heph2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plakar/package.nix | 28 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix    |  4 ++++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/pl/plakar/package.nix

diff --git a/pkgs/by-name/pl/plakar/package.nix b/pkgs/by-name/pl/plakar/package.nix
new file mode 100644
index 000000000000..cd4c13701084
--- /dev/null
+++ b/pkgs/by-name/pl/plakar/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+}:
+
+buildGoModule rec {
+  pname = "plakar";
+  version = "0.4.23-alpha";
+
+  src = fetchFromGitHub {
+    owner = "PlakarKorp";
+    repo = "plakar";
+    tag = "v${version}";
+    hash = "sha256-sDtIITf2jn8ujlUCQPnHHiNCJyRY4+dF+CHvRbGX8mU=";
+  };
+
+  vendorHash = "sha256-VnookVszPUwAX9w05QY1frS3h1QccgkBEu99efQqpk8=";
+
+  meta = {
+    homepage = "https://plakar.io";
+    changelog = "https://github.com/PlakarKorp/plakar/releases/tag/v${version}";
+    description = "Effortless, distributed backup solution";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ heph2 ];
+    mainProgram = "plakar";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aa6cdc64dc4f..1009b8220d24 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4689,6 +4689,10 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
+  plakar = callPackage ../by-name/pl/plakar/package.nix {
+    buildGoModule = buildGo123Module;
+  };
+
   plan9port = darwin.apple_sdk_11_0.callPackage ../tools/system/plan9port {
     inherit (darwin.apple_sdk_11_0.frameworks) Carbon Cocoa IOKit Metal QuartzCore;
     inherit (darwin) DarwinTools;
