From: "Mathew Polzin" <matt.polzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ijq: move to pkgs/by-name
Date: Sat, 10 Aug 2024 22:32:00 +0000
Message-ID: <333783.patch.8fa374304f55@nixpkgs.nixlore.dev>
In-Reply-To: <333783@nixpkgs.nixlore.dev>
References: <333783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333783/commits/8fa374304f55593f82f37ccd86dffc732ef782f8
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ij/ijq/package.nix        | 57 ++++++++++++++++++++++++++
 pkgs/development/tools/ijq/default.nix | 57 --------------------------
 pkgs/top-level/all-packages.nix        |  2 -
 3 files changed, 57 insertions(+), 59 deletions(-)
 create mode 100644 pkgs/by-name/ij/ijq/package.nix
 delete mode 100644 pkgs/development/tools/ijq/default.nix

diff --git a/pkgs/by-name/ij/ijq/package.nix b/pkgs/by-name/ij/ijq/package.nix
new file mode 100644
index 000000000000..69514ad3c648
--- /dev/null
+++ b/pkgs/by-name/ij/ijq/package.nix
@@ -0,0 +1,57 @@
+{
+  buildGoModule,
+  fetchFromSourcehut,
+  lib,
+  jq,
+  installShellFiles,
+  makeBinaryWrapper,
+  scdoc,
+}:
+
+buildGoModule rec {
+  pname = "ijq";
+  version = "1.1.1";
+
+  src = fetchFromSourcehut {
+    owner = "~gpanders";
+    repo = "ijq";
+    rev = "v${version}";
+    hash = "sha256-rnSpXMadZW6I+7tIYqr1Cb4z00gdREsqin/r6OXaDMA=";
+  };
+
+  vendorHash = "sha256-zRa8MPWFvcoVm+LstbSAl1VY3oWMujZPjWS/ti1VXjE=";
+
+  nativeBuildInputs = [
+    installShellFiles
+    makeBinaryWrapper
+    scdoc
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.Version=${version}"
+  ];
+
+  postBuild = ''
+    scdoc < ijq.1.scd > ijq.1
+    installManPage ijq.1
+  '';
+
+  postInstall = ''
+    wrapProgram "$out/bin/ijq" \
+      --prefix PATH : "${lib.makeBinPath [ jq ]}"
+  '';
+
+  meta = with lib; {
+    description = "Interactive wrapper for jq";
+    mainProgram = "ijq";
+    homepage = "https://git.sr.ht/~gpanders/ijq";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [
+      justinas
+      mattpolzin
+      SuperSandro2000
+    ];
+  };
+}
diff --git a/pkgs/development/tools/ijq/default.nix b/pkgs/development/tools/ijq/default.nix
deleted file mode 100644
index 69514ad3c648..000000000000
--- a/pkgs/development/tools/ijq/default.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  buildGoModule,
-  fetchFromSourcehut,
-  lib,
-  jq,
-  installShellFiles,
-  makeBinaryWrapper,
-  scdoc,
-}:
-
-buildGoModule rec {
-  pname = "ijq";
-  version = "1.1.1";
-
-  src = fetchFromSourcehut {
-    owner = "~gpanders";
-    repo = "ijq";
-    rev = "v${version}";
-    hash = "sha256-rnSpXMadZW6I+7tIYqr1Cb4z00gdREsqin/r6OXaDMA=";
-  };
-
-  vendorHash = "sha256-zRa8MPWFvcoVm+LstbSAl1VY3oWMujZPjWS/ti1VXjE=";
-
-  nativeBuildInputs = [
-    installShellFiles
-    makeBinaryWrapper
-    scdoc
-  ];
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X main.Version=${version}"
-  ];
-
-  postBuild = ''
-    scdoc < ijq.1.scd > ijq.1
-    installManPage ijq.1
-  '';
-
-  postInstall = ''
-    wrapProgram "$out/bin/ijq" \
-      --prefix PATH : "${lib.makeBinPath [ jq ]}"
-  '';
-
-  meta = with lib; {
-    description = "Interactive wrapper for jq";
-    mainProgram = "ijq";
-    homepage = "https://git.sr.ht/~gpanders/ijq";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [
-      justinas
-      mattpolzin
-      SuperSandro2000
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6f22aaf47e6f..e7f422ecc77a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8932,8 +8932,6 @@ with pkgs;
     packages = config.ihaskell.packages or (_: []);
   };
 
-  ijq = callPackage ../development/tools/ijq { };
-
   iruby = callPackage ../applications/editors/jupyter-kernels/iruby { };
 
   ike-scan = callPackage ../tools/security/ike-scan { };
