From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hof: 0.6.9-beta.1 -> 0.6.9
Date: Tue, 05 Nov 2024 09:56:02 +0000
Message-ID: <353785.patch.954183779d51@nixpkgs.nixlore.dev>
In-Reply-To: <353785@nixpkgs.nixlore.dev>
References: <353785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353785/commits/954183779d5142f3d3ff470b6b9d035852465e66
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/hof/package.nix | 15 +++++++++------
 pkgs/top-level/all-packages.nix |  4 ++++
 2 files changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ho/hof/package.nix b/pkgs/by-name/ho/hof/package.nix
index 682a1c48cc0b..831a41cc16e3 100644
--- a/pkgs/by-name/ho/hof/package.nix
+++ b/pkgs/by-name/ho/hof/package.nix
@@ -3,22 +3,23 @@
   buildGoModule,
   fetchFromGitHub,
   installShellFiles,
+  nix-update-script,
 }:
 
 buildGoModule rec {
   pname = "hof";
-  version = "0.6.9-beta.1";
+  version = "0.6.9";
 
   src = fetchFromGitHub {
     owner = "hofstadter-io";
     repo = "hof";
     rev = "v${version}";
-    hash = "sha256-4yVP6DRHrsp52VxBhr7qppPhInYEsvPbIfxxQcRwHTw=";
+    hash = "sha256-okY+CkPnlndy5H4M1+T1CY21+63+KPBinHoa5+8kQ2M=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
 
-  vendorHash = "sha256-cDUcYwcxPn+9TEP5lhVJXofijCZX94Is+Qt41PqUgjI=";
+  vendorHash = "sha256-SmUEVWIyV6k5Lu5zeKGqpij3zUNRZQmIgtf8/Hf7UUs=";
 
   subPackages = [ "./cmd/hof/main.go" ];
 
@@ -31,11 +32,13 @@ buildGoModule rec {
       --zsh <($out/bin/hof completion zsh)
   '';
 
-  meta = with lib; {
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
     homepage = "https://github.com/hofstadter-io/hof";
     description = "Framework that joins data models, schemas, code generation, and a task engine. Language and technology agnostic";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ jfvillablanca ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ jfvillablanca ];
     mainProgram = "hof";
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 55968eed1355..681389d9e48e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38429,4 +38429,8 @@ with pkgs;
   dillo = callPackage ../by-name/di/dillo/package.nix {
     fltk = fltk13;
   };
+
+  hof = callPackage ../by-name/ho/hof/package.nix {
+    buildGoModule = buildGo122Module;
+  };
 }
