From: "luftmensch-luftmensch" <valentinobocchetti59@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] allmark: migrate to buildGoModule
Date: Sat, 08 Jun 2024 08:57:28 +0000
Message-ID: <318220.patch.f27bd6fd0a2b@nixpkgs.nixlore.dev>
In-Reply-To: <318220@nixpkgs.nixlore.dev>
References: <318220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318220/commits/f27bd6fd0a2bbf27fae725d0c00fc5a05fbdc433
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/allmark/package.nix | 39 +++++++++++++++++++++++++++++
 pkgs/servers/allmark/default.nix    | 28 ---------------------
 pkgs/top-level/all-packages.nix     |  2 --
 3 files changed, 39 insertions(+), 30 deletions(-)
 create mode 100644 pkgs/by-name/al/allmark/package.nix
 delete mode 100644 pkgs/servers/allmark/default.nix

diff --git a/pkgs/by-name/al/allmark/package.nix b/pkgs/by-name/al/allmark/package.nix
new file mode 100644
index 000000000000..1fcdfce5f6bd
--- /dev/null
+++ b/pkgs/by-name/al/allmark/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "allmark";
+  version = "0.10.0";
+
+  src = fetchFromGitHub {
+    owner = "andreaskoch";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-JfNn/e+cSq1pkeXs7A2dMsyhwOnh7x2bwm6dv6NOjLU=";
+  };
+
+  postPatch = ''
+    go mod init github.com/andreaskoch/allmark
+  '';
+
+  vendorHash = null;
+
+  postInstall = ''
+    mv $out/bin/{cli,allmark}
+  '';
+
+  meta = {
+    description = "Cross-platform markdown web server";
+    homepage = "https://github.com/andreaskoch/allmark";
+    changelog = "https://github.com/andreaskoch/allmark/-/releases/v${version}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
+      luftmensch-luftmensch
+      urandom
+    ];
+    mainProgram = "allmark";
+  };
+}
diff --git a/pkgs/servers/allmark/default.nix b/pkgs/servers/allmark/default.nix
deleted file mode 100644
index e062c866cd3c..000000000000
--- a/pkgs/servers/allmark/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ buildGoPackage, fetchFromGitHub, lib }:
-
-buildGoPackage rec {
-  pname = "allmark";
-  version = "0.10.0";
-
-  src = fetchFromGitHub {
-    owner = "andreaskoch";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-JfNn/e+cSq1pkeXs7A2dMsyhwOnh7x2bwm6dv6NOjLU=";
-  };
-
-  goPackagePath = "github.com/andreaskoch/allmark";
-
-  postInstall = ''
-    mv $out/bin/{cli,allmark}
-  '';
-
-  meta = with lib; {
-    description = "Cross-platform markdown web server";
-    homepage = "https://github.com/andreaskoch/allmark";
-    changelog = "https://github.com/andreaskoch/allmark/-/releases/v${version}";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ urandom ];
-    mainProgram = "allmark";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 169e0f6bc72c..b122c95ed12f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25374,8 +25374,6 @@ with pkgs;
 
   alerta-server = callPackage ../servers/monitoring/alerta { };
 
-  allmark = callPackage ../servers/allmark { };
-
   alps = callPackage ../servers/alps { };
 
   anuko-time-tracker = callPackage ../servers/web-apps/anuko-time-tracker { };
