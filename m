From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gofumpt: move to by-name
Date: Mon, 29 Jan 2024 08:30:14 +0000
Message-ID: <284717.patch.e6c2cf34ff5a@nixpkgs.nixlore.dev>
In-Reply-To: <284717@nixpkgs.nixlore.dev>
References: <284717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284717/commits/e6c2cf34ff5abb37a25f7208687b355b68e38156
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gofumpt/package.nix        | 51 ++++++++++++++++++++++
 pkgs/development/tools/gofumpt/default.nix | 51 ----------------------
 pkgs/top-level/all-packages.nix            |  2 -
 3 files changed, 51 insertions(+), 53 deletions(-)
 create mode 100644 pkgs/by-name/go/gofumpt/package.nix
 delete mode 100644 pkgs/development/tools/gofumpt/default.nix

diff --git a/pkgs/by-name/go/gofumpt/package.nix b/pkgs/by-name/go/gofumpt/package.nix
new file mode 100644
index 000000000000..beb39d8179e9
--- /dev/null
+++ b/pkgs/by-name/go/gofumpt/package.nix
@@ -0,0 +1,51 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, nix-update-script
+, testers
+, gofumpt
+}:
+
+buildGoModule rec {
+  pname = "gofumpt";
+  version = "0.6.0";
+
+  src = fetchFromGitHub {
+    owner = "mvdan";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-94aaLqoalFredkxaSPgJEnFtKw7GmkkL5N+I8ws9zxY=";
+  };
+
+  vendorHash = "sha256-q8+Blzab9TLTRY2/KncIlVp53+K6YWzg1D0SS7FPM9I=";
+
+  CGO_ENABLED = "0";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=v${version}"
+  ];
+
+  checkFlags = [
+    # Requires network access (Error: module lookup disabled by GOPROXY=off).
+    "-skip=^TestScript/diagnose$"
+  ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion {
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
index beb39d8179e9..000000000000
--- a/pkgs/development/tools/gofumpt/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{ lib
-, buildGoModule
-, fetchFromGitHub
-, nix-update-script
-, testers
-, gofumpt
-}:
-
-buildGoModule rec {
-  pname = "gofumpt";
-  version = "0.6.0";
-
-  src = fetchFromGitHub {
-    owner = "mvdan";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-94aaLqoalFredkxaSPgJEnFtKw7GmkkL5N+I8ws9zxY=";
-  };
-
-  vendorHash = "sha256-q8+Blzab9TLTRY2/KncIlVp53+K6YWzg1D0SS7FPM9I=";
-
-  CGO_ENABLED = "0";
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X main.version=v${version}"
-  ];
-
-  checkFlags = [
-    # Requires network access (Error: module lookup disabled by GOPROXY=off).
-    "-skip=^TestScript/diagnose$"
-  ];
-
-  passthru = {
-    updateScript = nix-update-script { };
-    tests.version = testers.testVersion {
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
index 4b59863a7228..1e39872833ac 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28358,8 +28358,6 @@ with pkgs;
 
   go-callvis = callPackage ../development/tools/go-callvis { };
 
-  gofumpt = callPackage ../development/tools/gofumpt { };
-
   gotags = callPackage ../development/tools/gotags { };
 
   go-task = callPackage ../development/tools/go-task { };
