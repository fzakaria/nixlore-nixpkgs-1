From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/35] gopls: move to by-name
Date: Thu, 25 Jul 2024 20:40:02 +0000
Message-ID: <329997.patch.e1681750202d@nixpkgs.nixlore.dev>
In-Reply-To: <329997@nixpkgs.nixlore.dev>
References: <329997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329997/commits/e1681750202da216f47b9dd95a2a605a6d8f2b03
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gopls/package.nix             | 33 +++++++++++++++++++
 .../tools/language-servers/gopls/default.nix  | 33 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 33 insertions(+), 35 deletions(-)
 create mode 100644 pkgs/by-name/go/gopls/package.nix
 delete mode 100644 pkgs/development/tools/language-servers/gopls/default.nix

diff --git a/pkgs/by-name/go/gopls/package.nix b/pkgs/by-name/go/gopls/package.nix
new file mode 100644
index 000000000000..655a6a8c1ff4
--- /dev/null
+++ b/pkgs/by-name/go/gopls/package.nix
@@ -0,0 +1,33 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "gopls";
+  version = "0.16.1";
+
+  src = fetchFromGitHub {
+    owner = "golang";
+    repo = "tools";
+    rev = "gopls/v${version}";
+    hash = "sha256-4RpQrlFj0stefVBouxyYN3Pf0PkYZ4cn4IKIskqUhVY=";
+  };
+
+  modRoot = "gopls";
+  vendorHash = "sha256-D+ew0XyHRns1i9KAdV5vhCs3Uu338EujYjwU6IIZ8OY=";
+
+  # https://github.com/golang/tools/blob/9ed98faa/gopls/main.go#L27-L30
+  ldflags = [ "-X main.version=v${version}" ];
+
+  doCheck = false;
+
+  # Only build gopls, and not the integration tests or documentation generator.
+  subPackages = [ "." ];
+
+  meta = with lib; {
+    description = "Official language server for the Go language";
+    homepage = "https://github.com/golang/tools/tree/master/gopls";
+    changelog = "https://github.com/golang/tools/releases/tag/${src.rev}";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ mic92 rski SuperSandro2000 zimbatm ];
+    mainProgram = "gopls";
+  };
+}
diff --git a/pkgs/development/tools/language-servers/gopls/default.nix b/pkgs/development/tools/language-servers/gopls/default.nix
deleted file mode 100644
index 655a6a8c1ff4..000000000000
--- a/pkgs/development/tools/language-servers/gopls/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub }:
-
-buildGoModule rec {
-  pname = "gopls";
-  version = "0.16.1";
-
-  src = fetchFromGitHub {
-    owner = "golang";
-    repo = "tools";
-    rev = "gopls/v${version}";
-    hash = "sha256-4RpQrlFj0stefVBouxyYN3Pf0PkYZ4cn4IKIskqUhVY=";
-  };
-
-  modRoot = "gopls";
-  vendorHash = "sha256-D+ew0XyHRns1i9KAdV5vhCs3Uu338EujYjwU6IIZ8OY=";
-
-  # https://github.com/golang/tools/blob/9ed98faa/gopls/main.go#L27-L30
-  ldflags = [ "-X main.version=v${version}" ];
-
-  doCheck = false;
-
-  # Only build gopls, and not the integration tests or documentation generator.
-  subPackages = [ "." ];
-
-  meta = with lib; {
-    description = "Official language server for the Go language";
-    homepage = "https://github.com/golang/tools/tree/master/gopls";
-    changelog = "https://github.com/golang/tools/releases/tag/${src.rev}";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ mic92 rski SuperSandro2000 zimbatm ];
-    mainProgram = "gopls";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 742e1e94c996..ae048313aa50 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17552,8 +17552,6 @@ with pkgs;
 
   glslls = callPackage ../development/tools/language-servers/glslls { };
 
-  gopls = callPackage ../development/tools/language-servers/gopls { };
-
   helm-ls = callPackage ../development/tools/language-servers/helm-ls { };
 
   javascript-typescript-langserver = callPackage ../development/tools/language-servers/javascript-typescript-langserver { };
