From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] gpredict-unstable: init at 2.4.0-unstable-2024-09-17
Date: Tue, 22 Apr 2025 07:28:37 +0000
Message-ID: <400758.patch.6eae678208a1@nixpkgs.nixlore.dev>
In-Reply-To: <400758@nixpkgs.nixlore.dev>
References: <400758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400758/commits/6eae678208a110007f020ec2e1f607ee93e6eb0b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 62e8f9d76f96b2f064a6f67f50cc798668d78c77)
---
 pkgs/by-name/gp/gpredict-unstable/package.nix | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/gp/gpredict-unstable/package.nix

diff --git a/pkgs/by-name/gp/gpredict-unstable/package.nix b/pkgs/by-name/gp/gpredict-unstable/package.nix
new file mode 100644
index 000000000000..b048563a747b
--- /dev/null
+++ b/pkgs/by-name/gp/gpredict-unstable/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  fetchFromGitHub,
+  goocanvas3,
+  nix-update-script,
+  gpredict,
+}:
+
+(gpredict.override {
+  goocanvas2 = goocanvas3;
+}).overrideAttrs
+  (finalAttrs: {
+    # Next version is 2.4.0
+    version = "2.4.0-unstable-2024-09-17";
+
+    src = fetchFromGitHub {
+      owner = "csete";
+      repo = "gpredict";
+      rev = "91a4a3fb15e7eab0374d1bb7c859d386818b48ee";
+      hash = "sha256-/XCJ+jCSY4o0OLVVY6OGvnmMw6aI/iQOhjyLYWPj7Ec=";
+    };
+
+    patches = [ ];
+
+    passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+  })
