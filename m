From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] journalist: init at 1.0.0-unstable-2024-06-15
Date: Sat, 08 Jun 2024 17:21:36 +0000
Message-ID: <318324.patch.b3c4da5cdf8b@nixpkgs.nixlore.dev>
In-Reply-To: <318324@nixpkgs.nixlore.dev>
References: <318324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318324/commits/b3c4da5cdf8b88a5e124aa4e858a86b4211cd56c
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/journalist/package.nix | 46 ++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/jo/journalist/package.nix

diff --git a/pkgs/by-name/jo/journalist/package.nix b/pkgs/by-name/jo/journalist/package.nix
new file mode 100644
index 000000000000..6e43151092a0
--- /dev/null
+++ b/pkgs/by-name/jo/journalist/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildGoModule,
+  fetchpatch,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "journalist";
+  version = "1.0.0-unstable-2024-06-15";
+
+  src = fetchFromGitHub {
+    owner = "mrusme";
+    repo = "journalist";
+    rev = "93781b1278e271995769f576b74fee794a19de14";
+    hash = "sha256-RRo9AEaHJPzN9+oW5kIBUNCPVdFkY2USOIZeUts8P/M=";
+  };
+
+  overrideModAttrs = _oldAttrs: {
+    patches = [
+      # fix go.sum by adding missing module
+      # see https://github.com/mrusme/journalist/pull/18
+      (fetchpatch {
+        name = "fix-go-sum.patch";
+        url = "https://github.com/mrusme/journalist/commit/546585222993586057a12ab4e9b38000c537f6cf.patch";
+        hash = "sha256-+QZhP/Har5UVi1pvqB6wWY0+xKqP0B8QukCcNlGkqxQ=";
+      })
+    ];
+  };
+
+  vendorHash = "sha256-fEHVc9kRbeeXICWhJshLp9JK/ICBR/RB5SVChJzSXpI=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/mrusme/journalist/journalistd.VERSION=${version}"
+  ];
+
+  meta = {
+    description = "RSS aggregator";
+    homepage = "https://github.com/mrusme/journalist";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ moraxyc ];
+    mainProgram = "journalist";
+  };
+}
