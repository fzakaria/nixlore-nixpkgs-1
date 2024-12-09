From: =?utf-8?q?Ga=C3=ABl_Reyrol?= <me@gaelreyrol.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mago: init at 0.0.9
Date: Mon, 09 Dec 2024 15:01:23 +0000
Message-ID: <363602.patch.9652d1b8f82b@nixpkgs.nixlore.dev>
In-Reply-To: <363602@nixpkgs.nixlore.dev>
References: <363602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363602/commits/9652d1b8f82b4aface37aa31de5b454b670f2736
X-GitHub-Login: gaelreyrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mago/package.nix | 38 ++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/ma/mago/package.nix

diff --git a/pkgs/by-name/ma/mago/package.nix b/pkgs/by-name/ma/mago/package.nix
new file mode 100644
index 000000000000..ffe3f06d68a0
--- /dev/null
+++ b/pkgs/by-name/ma/mago/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  testers,
+  mago,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "mago";
+  version = "0.0.9";
+
+  src = fetchFromGitHub {
+    owner = "carthage-software";
+    repo = "mago";
+    tag = version;
+    hash = "sha256-MeI2pya0K1W7tbEJU8VrT6b0wYlr9Q7MTi27+wHfJjg=";
+  };
+
+  cargoHash = "sha256-LcY04XkTQHpixPPPs86OVO1ehPrcdynKmScgfWEU24Q=";
+
+  passthru = {
+    tests.version = testers.testVersion {
+      package = mago;
+      command = "mago --version";
+      version = "mago-cli ${version}";
+    };
+  };
+
+  meta = {
+    changelog = "https://github.com/carthage-software/mago/releases/tag/${version}";
+    description = "Toolchain for PHP that aims to provide a set of tools to help developers write better code";
+    homepage = "https://github.com/carthage-software/mago";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ gaelreyrol ];
+    mainProgram = "mago";
+  };
+}
