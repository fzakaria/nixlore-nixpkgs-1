From: "amesgen" <amesgen@amesgen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] gh-actions-cache: move to by-name
Date: Wed, 31 Jul 2024 20:35:26 +0000
Message-ID: <331374.patch.9ca377682729@nixpkgs.nixlore.dev>
In-Reply-To: <331374@nixpkgs.nixlore.dev>
References: <331374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331374/commits/9ca37768272983b28ee60cd4815b3a6fe55c3825
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/gh-actions-cache/package.nix | 36 ++++++++++++++++++++
 pkgs/tools/misc/gh-actions-cache/default.nix | 36 --------------------
 pkgs/top-level/all-packages.nix              |  2 --
 3 files changed, 36 insertions(+), 38 deletions(-)
 create mode 100644 pkgs/by-name/gh/gh-actions-cache/package.nix
 delete mode 100644 pkgs/tools/misc/gh-actions-cache/default.nix

diff --git a/pkgs/by-name/gh/gh-actions-cache/package.nix b/pkgs/by-name/gh/gh-actions-cache/package.nix
new file mode 100644
index 000000000000..2575beabf82a
--- /dev/null
+++ b/pkgs/by-name/gh/gh-actions-cache/package.nix
@@ -0,0 +1,36 @@
+{ lib
+, fetchFromGitHub
+, buildGoModule
+}:
+
+buildGoModule rec {
+  pname = "gh-actions-cache";
+  version = "1.0.4";
+
+  src = fetchFromGitHub {
+    owner = "actions";
+    repo = "gh-actions-cache";
+    rev = "v${version}";
+    hash = "sha256-GVha3xxLTBTiKfAjGb2q9btsGYzWQivGLyZ4Gg0s/N0=";
+  };
+
+  vendorHash = "sha256-4/Zt+ga3abEPtR0FjWIsDpOiG1bfVtVuLuXP8aHbzqk=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  # Needed for tests.
+  # https://github.com/actions/gh-actions-cache/issues/53#issuecomment-1464954495
+  env.GH_TOKEN = "dummy-token-to-facilitate-rest-client";
+
+  meta = {
+    description = "gh extension to manage GitHub Actions caches";
+    homepage = "https://github.com/actions/gh-actions-cache";
+    changelog = "https://github.com/actions/gh-actions-cache/releases/tag/${src.rev}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ amesgen ];
+    mainProgram = "gh-actions-cache";
+  };
+}
diff --git a/pkgs/tools/misc/gh-actions-cache/default.nix b/pkgs/tools/misc/gh-actions-cache/default.nix
deleted file mode 100644
index 2575beabf82a..000000000000
--- a/pkgs/tools/misc/gh-actions-cache/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{ lib
-, fetchFromGitHub
-, buildGoModule
-}:
-
-buildGoModule rec {
-  pname = "gh-actions-cache";
-  version = "1.0.4";
-
-  src = fetchFromGitHub {
-    owner = "actions";
-    repo = "gh-actions-cache";
-    rev = "v${version}";
-    hash = "sha256-GVha3xxLTBTiKfAjGb2q9btsGYzWQivGLyZ4Gg0s/N0=";
-  };
-
-  vendorHash = "sha256-4/Zt+ga3abEPtR0FjWIsDpOiG1bfVtVuLuXP8aHbzqk=";
-
-  ldflags = [
-    "-s"
-    "-w"
-  ];
-
-  # Needed for tests.
-  # https://github.com/actions/gh-actions-cache/issues/53#issuecomment-1464954495
-  env.GH_TOKEN = "dummy-token-to-facilitate-rest-client";
-
-  meta = {
-    description = "gh extension to manage GitHub Actions caches";
-    homepage = "https://github.com/actions/gh-actions-cache";
-    changelog = "https://github.com/actions/gh-actions-cache/releases/tag/${src.rev}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ amesgen ];
-    mainProgram = "gh-actions-cache";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 04fdab284479..43aa1cedfbcc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1783,8 +1783,6 @@ with pkgs;
 
   gfshare = callPackage ../tools/security/gfshare { };
 
-  gh-actions-cache = callPackage ../tools/misc/gh-actions-cache { };
-
   gh-cal = callPackage ../tools/misc/gh-cal {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
