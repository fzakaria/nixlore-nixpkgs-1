From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gofumpt: move to by-name
Date: Sun, 24 Dec 2023 10:12:48 +0000
Message-ID: <276438.patch.491de309168c@nixpkgs.nixlore.dev>
In-Reply-To: <276438@nixpkgs.nixlore.dev>
References: <276438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276438/commits/491de309168c26963042d4d61c8e9ac172684409
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gofumpt/package.nix        | 47 ++++++++++++++++++++++
 pkgs/development/tools/gofumpt/default.nix | 47 ----------------------
 pkgs/top-level/all-packages.nix            |  2 -
 3 files changed, 47 insertions(+), 49 deletions(-)
 create mode 100644 pkgs/by-name/go/gofumpt/package.nix
 delete mode 100644 pkgs/development/tools/gofumpt/default.nix

diff --git a/pkgs/by-name/go/gofumpt/package.nix b/pkgs/by-name/go/gofumpt/package.nix
new file mode 100644
index 000000000000..0949c1ff9dd6
--- /dev/null
+++ b/pkgs/by-name/go/gofumpt/package.nix
@@ -0,0 +1,47 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, nix-update-script
+, testVersion
+, gofumpt
+}:
+
+buildGoModule rec {
+  pname = "gofumpt";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "mvdan";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-3buGLgxAaAIwLXWLpX+K7VRx47DuvUI4W8vw4TuXSts=";
+  };
+
+  vendorHash = "sha256-W0WKEQgOIFloWsB4E1RTICVKVlj9ChGSpo92X+bjNEk=";
+
+  CGO_ENABLED = "0";
+
+  ldflags = "-s -w -X main.version=v${version}";
+
+  checkFlags = [
+    # Requires network access (Error: module lookup disabled by GOPROXY=off).
+    "-skip=^TestScript/diagnose$"
+  ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testVersion {
+      package = gofumpt;
+      version = "v${version}";
+    };
+  };
+
+  meta = with lib; {
+    description = "A stricter gofmt";
+    homepage = "https://github.com/mvdan/gofumpt";
+    changelog = "https://github.com/mvdan/gofumpt/releases/tag/v${version}";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ rvolosatovs katexochen ];
+    mainProgram = "gofumpt";
+  };
+}
diff --git a/pkgs/development/tools/gofumpt/default.nix b/pkgs/development/tools/gofumpt/default.nix
deleted file mode 100644
index 0949c1ff9dd6..000000000000
--- a/pkgs/development/tools/gofumpt/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{ lib
-, buildGoModule
-, fetchFromGitHub
-, nix-update-script
-, testVersion
-, gofumpt
-}:
-
-buildGoModule rec {
-  pname = "gofumpt";
-  version = "0.5.0";
-
-  src = fetchFromGitHub {
-    owner = "mvdan";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-3buGLgxAaAIwLXWLpX+K7VRx47DuvUI4W8vw4TuXSts=";
-  };
-
-  vendorHash = "sha256-W0WKEQgOIFloWsB4E1RTICVKVlj9ChGSpo92X+bjNEk=";
-
-  CGO_ENABLED = "0";
-
-  ldflags = "-s -w -X main.version=v${version}";
-
-  checkFlags = [
-    # Requires network access (Error: module lookup disabled by GOPROXY=off).
-    "-skip=^TestScript/diagnose$"
-  ];
-
-  passthru = {
-    updateScript = nix-update-script { };
-    tests.version = testVersion {
-      package = gofumpt;
-      version = "v${version}";
-    };
-  };
-
-  meta = with lib; {
-    description = "A stricter gofmt";
-    homepage = "https://github.com/mvdan/gofumpt";
-    changelog = "https://github.com/mvdan/gofumpt/releases/tag/v${version}";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ rvolosatovs katexochen ];
-    mainProgram = "gofumpt";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3609d5da2ac2..a10cd09828ad 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28443,8 +28443,6 @@ with pkgs;
 
   go-callvis = callPackage ../development/tools/go-callvis { };
 
-  gofumpt = callPackage ../development/tools/gofumpt { };
-
   gotags = callPackage ../development/tools/gotags { };
 
   go-task = callPackage ../development/tools/go-task { };
