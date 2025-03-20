From: "bubblepipe" <bubblepipe42@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] longcat: init at 0.0.12
Date: Thu, 20 Mar 2025 15:15:32 +0000
Message-ID: <391586.patch.b087a23ccb24@nixpkgs.nixlore.dev>
In-Reply-To: <391586@nixpkgs.nixlore.dev>
References: <391586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391586/commits/b087a23ccb24b55abf6be09381ebc30d6e4ff909
X-GitHub-Login: andrew-field
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mattn/longcat
(cherry picked from commit 6b6f42746b5ca36fd9b123145450766c0f715cfb)
---
 maintainers/maintainer-list.nix     |  6 +++++
 pkgs/by-name/lo/longcat/package.nix | 36 +++++++++++++++++++++++++++++
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/lo/longcat/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 306c6563e064..9ca4de305fa2 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3322,6 +3322,12 @@
     githubId = 32319131;
     name = "Brett L";
   };
+  bubblepipe = {
+    email = "bubblepipe42@gmail.com";
+    github = "bubblepipe";
+    githubId = 30717258;
+    name = "bubblepipe";
+  };
   buckley310 = {
     email = "sean.bck@gmail.com";
     matrix = "@buckley310:matrix.org";
diff --git a/pkgs/by-name/lo/longcat/package.nix b/pkgs/by-name/lo/longcat/package.nix
new file mode 100644
index 000000000000..47d819594717
--- /dev/null
+++ b/pkgs/by-name/lo/longcat/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+let
+  version = "0.0.12";
+in
+buildGoModule {
+  pname = "longcat";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "mattn";
+    repo = "longcat";
+    tag = "v${version}";
+    hash = "sha256-MiUkI7qCN/rDJUkBCyET19CH4iYnl1HwKjRZD2dCTVM=";
+  };
+
+  vendorHash = "sha256-ka58YOoyBKLX8Z9ak2+rERXsY3rPUaOanfIFErCJCdE=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/mattn/longcat";
+    description = "Renders a picture of a long cat on the terminal.";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    mainProgram = "longcat";
+    maintainers = with lib.maintainers; [
+      bubblepipe
+    ];
+  };
+}
