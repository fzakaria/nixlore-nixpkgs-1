From: "Norbert Melzer" <timmelzer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] exercism: move to by-name
Date: Thu, 22 Aug 2024 20:13:45 +0000
Message-ID: <336615.patch.32a894160ca8@nixpkgs.nixlore.dev>
In-Reply-To: <336615@nixpkgs.nixlore.dev>
References: <336615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336615/commits/32a894160ca809a0a097977b0f232fdcf7ceb918
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/exercism/default.nix | 29 ---------------------
 pkgs/by-name/ex/exercism/package.nix        | 29 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 --
 3 files changed, 29 insertions(+), 31 deletions(-)
 delete mode 100644 pkgs/applications/misc/exercism/default.nix
 create mode 100644 pkgs/by-name/ex/exercism/package.nix

diff --git a/pkgs/applications/misc/exercism/default.nix b/pkgs/applications/misc/exercism/default.nix
deleted file mode 100644
index bcd611573aed..000000000000
--- a/pkgs/applications/misc/exercism/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub, nix-update-script }:
-
-buildGoModule rec {
-  pname = "exercism";
-  version = "3.4.1";
-
-  src = fetchFromGitHub {
-    owner = "exercism";
-    repo  = "cli";
-    rev   = "refs/tags/v${version}";
-    hash  = "sha256-ohqfwK0RWSY7/GsUa/VTAD5pcuzQIkx8z3n5rKEb7hY=";
-  };
-
-  vendorHash = "sha256-xY3C3emqtPIKyxIN9aEkrLXhTxWNmo0EJXNZVtbtIvs=";
-
-  doCheck = false;
-
-  subPackages = [ "./exercism" ];
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = with lib; {
-   inherit (src.meta) homepage;
-   description = "Go based command line tool for exercism.io";
-   license     = licenses.mit;
-   maintainers = [ maintainers.rbasso maintainers.nobbz ];
-   mainProgram = "exercism";
-  };
-}
diff --git a/pkgs/by-name/ex/exercism/package.nix b/pkgs/by-name/ex/exercism/package.nix
new file mode 100644
index 000000000000..bcd611573aed
--- /dev/null
+++ b/pkgs/by-name/ex/exercism/package.nix
@@ -0,0 +1,29 @@
+{ lib, buildGoModule, fetchFromGitHub, nix-update-script }:
+
+buildGoModule rec {
+  pname = "exercism";
+  version = "3.4.1";
+
+  src = fetchFromGitHub {
+    owner = "exercism";
+    repo  = "cli";
+    rev   = "refs/tags/v${version}";
+    hash  = "sha256-ohqfwK0RWSY7/GsUa/VTAD5pcuzQIkx8z3n5rKEb7hY=";
+  };
+
+  vendorHash = "sha256-xY3C3emqtPIKyxIN9aEkrLXhTxWNmo0EJXNZVtbtIvs=";
+
+  doCheck = false;
+
+  subPackages = [ "./exercism" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+   inherit (src.meta) homepage;
+   description = "Go based command line tool for exercism.io";
+   license     = licenses.mit;
+   maintainers = [ maintainers.rbasso maintainers.nobbz ];
+   mainProgram = "exercism";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 80a71f731b9d..96f1f49c4b9a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29775,8 +29775,6 @@ with pkgs;
 
   exaile = callPackage ../applications/audio/exaile { };
 
-  exercism = callPackage ../applications/misc/exercism { };
-
   expenses = callPackage ../applications/misc/expenses { };
 
   furtherance = callPackage ../applications/misc/furtherance { };
