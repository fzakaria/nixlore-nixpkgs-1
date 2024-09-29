From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] miniflux: move to by-name
Date: Sun, 29 Sep 2024 23:14:03 +0000
Message-ID: <345383.patch.d7f0cdec396e@nixpkgs.nixlore.dev>
In-Reply-To: <345383@nixpkgs.nixlore.dev>
References: <345383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345383/commits/d7f0cdec396ef119fe287bf653f64c7f50f80d47
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/miniflux/package.nix | 41 ++++++++++++++++++++++++++++
 pkgs/servers/miniflux/default.nix    | 41 ----------------------------
 pkgs/top-level/all-packages.nix      |  2 +-
 3 files changed, 42 insertions(+), 42 deletions(-)
 create mode 100644 pkgs/by-name/mi/miniflux/package.nix
 delete mode 100644 pkgs/servers/miniflux/default.nix

diff --git a/pkgs/by-name/mi/miniflux/package.nix b/pkgs/by-name/mi/miniflux/package.nix
new file mode 100644
index 000000000000..c3e590e80fd4
--- /dev/null
+++ b/pkgs/by-name/mi/miniflux/package.nix
@@ -0,0 +1,41 @@
+{ lib, buildGoModule, fetchFromGitHub, installShellFiles, nixosTests, nix-update-script }:
+
+buildGoModule rec {
+  pname = "miniflux";
+  version = "2.2.1";
+
+  src = fetchFromGitHub {
+    owner = "miniflux";
+    repo = "v2";
+    rev = "refs/tags/${version}";
+    hash = "sha256-b4slACQl+3vDsioULVKscBhS8LvTxCUPDnO7GlT46CM=";
+  };
+
+  vendorHash = "sha256-PL5tc6MQRHloc3Dfw+FpWdqrXErFPjEb8RNPmHr7jSk=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  checkFlags = [ "-skip=TestClient" ]; # skip client tests as they require network access
+
+  ldflags = [
+    "-s" "-w" "-X miniflux.app/v2/internal/version.Version=${version}"
+  ];
+
+  postInstall = ''
+    mv $out/bin/miniflux.app $out/bin/miniflux
+    installManPage miniflux.1
+  '';
+
+  passthru = {
+    tests = nixosTests.miniflux;
+    updateScript = nix-update-script { };
+  };
+
+  meta = with lib; {
+    description = "Minimalist and opinionated feed reader";
+    homepage = "https://miniflux.app/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ rvolosatovs benpye emilylange ];
+    mainProgram = "miniflux";
+  };
+}
diff --git a/pkgs/servers/miniflux/default.nix b/pkgs/servers/miniflux/default.nix
deleted file mode 100644
index c3e590e80fd4..000000000000
--- a/pkgs/servers/miniflux/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub, installShellFiles, nixosTests, nix-update-script }:
-
-buildGoModule rec {
-  pname = "miniflux";
-  version = "2.2.1";
-
-  src = fetchFromGitHub {
-    owner = "miniflux";
-    repo = "v2";
-    rev = "refs/tags/${version}";
-    hash = "sha256-b4slACQl+3vDsioULVKscBhS8LvTxCUPDnO7GlT46CM=";
-  };
-
-  vendorHash = "sha256-PL5tc6MQRHloc3Dfw+FpWdqrXErFPjEb8RNPmHr7jSk=";
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  checkFlags = [ "-skip=TestClient" ]; # skip client tests as they require network access
-
-  ldflags = [
-    "-s" "-w" "-X miniflux.app/v2/internal/version.Version=${version}"
-  ];
-
-  postInstall = ''
-    mv $out/bin/miniflux.app $out/bin/miniflux
-    installManPage miniflux.1
-  '';
-
-  passthru = {
-    tests = nixosTests.miniflux;
-    updateScript = nix-update-script { };
-  };
-
-  meta = with lib; {
-    description = "Minimalist and opinionated feed reader";
-    homepage = "https://miniflux.app/";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ rvolosatovs benpye emilylange ];
-    mainProgram = "miniflux";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 821fff842acc..87ebacfe0869 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25050,7 +25050,7 @@ with pkgs;
 
   azuredatastudio = callPackage ../applications/misc/azuredatastudio { };
 
-  miniflux = callPackage ../servers/miniflux {
+  miniflux = callPackage ../by-name/mi/miniflux/package.nix {
     buildGoModule = buildGo123Module;
   };
 
