From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octoscan: init at 0-unstable-2024-08-25
Date: Sat, 14 Sep 2024 14:02:24 +0000
Message-ID: <341841.patch.311dbf93c8fd@nixpkgs.nixlore.dev>
In-Reply-To: <341841@nixpkgs.nixlore.dev>
References: <341841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341841/commits/311dbf93c8fda2a0f2e5c4a6a4a4077a6626139f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Static vulnerability scanner for GitHub action workflows

https://github.com/synacktiv/octoscan
---
 pkgs/by-name/oc/octoscan/package.nix | 33 ++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/oc/octoscan/package.nix

diff --git a/pkgs/by-name/oc/octoscan/package.nix b/pkgs/by-name/oc/octoscan/package.nix
new file mode 100644
index 000000000000..c3a6e4d50b96
--- /dev/null
+++ b/pkgs/by-name/oc/octoscan/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "octoscan";
+  version = "0-unstable-2024-08-25";
+
+  src = fetchFromGitHub {
+    owner = "synacktiv";
+    repo = "octoscan";
+    # https://github.com/synacktiv/octoscan/issues/7
+    rev = "69f0761fe4d31f7fe4050fde5fd807364155fde4";
+    hash = "sha256-2aCjqjBDXqGbu94o22JRpJ5nUv8U46JGRcrBJCINflQ=";
+  };
+
+  vendorHash = "sha256-9IT8qTFzn8otWGTBP7ODcT8iBckIJ/3+jkbF1dq6aDw=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "Static vulnerability scanner for GitHub action workflows";
+    homepage = "https://github.com/synacktiv/octoscan";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "octoscan";
+  };
+}
