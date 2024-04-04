From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] forgejo-runner: rename from forgejo-actions-runner
Date: Thu, 04 Apr 2024 00:14:36 +0000
Message-ID: <301383.patch.0e0d43445658@nixpkgs.nixlore.dev>
In-Reply-To: <301383@nixpkgs.nixlore.dev>
References: <301383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301383/commits/0e0d43445658106654f64807e2fc698d3a77c27f
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is to match the name upstream and other repositories use.

See https://code.forgejo.org/forgejo/runner and
https://repology.org/project/forgejo-runner/versions

Furthermore, upstream calls the resulting binary `forgejo-runner`
instead of `act_runner`.

https://code.forgejo.org/forgejo/runner/src/tag/v3.3.0/Makefile#L2

We should probably copy this.
---
 pkgs/by-name/fo/forgejo-runner/package.nix    | 43 +++++++++++++++++++
 .../forgejo-actions-runner/default.nix        | 43 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 -
 4 files changed, 44 insertions(+), 45 deletions(-)
 create mode 100644 pkgs/by-name/fo/forgejo-runner/package.nix
 delete mode 100644 pkgs/development/tools/continuous-integration/forgejo-actions-runner/default.nix

diff --git a/pkgs/by-name/fo/forgejo-runner/package.nix b/pkgs/by-name/fo/forgejo-runner/package.nix
new file mode 100644
index 000000000000..8d50fd8541b7
--- /dev/null
+++ b/pkgs/by-name/fo/forgejo-runner/package.nix
@@ -0,0 +1,43 @@
+{ lib
+, buildGoModule
+, fetchFromGitea
+, testers
+, forgejo-runner
+}:
+
+buildGoModule rec {
+  pname = "forgejo-runner";
+  version = "3.3.0";
+
+  src = fetchFromGitea {
+    domain = "code.forgejo.org";
+    owner = "forgejo";
+    repo = "runner";
+    rev = "v${version}";
+    hash = "sha256-ZpsHytsIp+ZW4DI7X9MmI7nZRnXVHvx905YdZGS6WMY=";
+  };
+
+  vendorHash = "sha256-5GnGXpMy1D7KpVAVroX07Vw5QKYYtwdIhQsk23WCLgc=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X gitea.com/gitea/act_runner/internal/pkg/ver.version=${src.rev}"
+  ];
+
+  doCheck = false; # Test try to lookup code.forgejo.org.
+
+  passthru.tests.version = testers.testVersion {
+    package = forgejo-runner;
+    version = src.rev;
+  };
+
+  meta = with lib; {
+    description = "A runner for Forgejo based on act";
+    homepage = "https://code.forgejo.org/forgejo/runner";
+    changelog = "https://gitea.com/gitea/act_runner/releases/tag/${src.rev}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ kranzes ];
+    mainProgram = "act_runner";
+  };
+}
diff --git a/pkgs/development/tools/continuous-integration/forgejo-actions-runner/default.nix b/pkgs/development/tools/continuous-integration/forgejo-actions-runner/default.nix
deleted file mode 100644
index dc5ad3708a0e..000000000000
--- a/pkgs/development/tools/continuous-integration/forgejo-actions-runner/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{ lib
-, buildGoModule
-, fetchFromGitea
-, testers
-, forgejo-actions-runner
-}:
-
-buildGoModule rec {
-  pname = "forgejo-actions-runner";
-  version = "3.3.0";
-
-  src = fetchFromGitea {
-    domain = "code.forgejo.org";
-    owner = "forgejo";
-    repo = "runner";
-    rev = "v${version}";
-    hash = "sha256-ZpsHytsIp+ZW4DI7X9MmI7nZRnXVHvx905YdZGS6WMY=";
-  };
-
-  vendorHash = "sha256-5GnGXpMy1D7KpVAVroX07Vw5QKYYtwdIhQsk23WCLgc=";
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X gitea.com/gitea/act_runner/internal/pkg/ver.version=${src.rev}"
-  ];
-
-  doCheck = false; # Test try to lookup code.forgejo.org.
-
-  passthru.tests.version = testers.testVersion {
-    package = forgejo-actions-runner;
-    version = src.rev;
-  };
-
-  meta = with lib; {
-    description = "A runner for Forgejo based on act";
-    homepage = "https://code.forgejo.org/forgejo/runner";
-    changelog = "https://gitea.com/gitea/act_runner/releases/tag/${src.rev}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ kranzes ];
-    mainProgram = "act_runner";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4dccb378bcf9..6b85d75ec185 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -355,6 +355,7 @@ mapAliases ({
   flutter2 = throw "flutter2 has been removed because it isn't updated anymore, and no packages in nixpkgs use it. If you still need it, use flutter.mkFlutter to get a custom version"; # Added 2023-07-03
   flutter37 = throw "flutter37 has been removed because it isn't updated anymore, and no packages in nixpkgs use it. If you still need it, use flutter.mkFlutter to get a custom version"; # Added 2023-07-03
   foldingathome = fahclient; # Added 2020-09-03
+  forgejo-actions-runner = forgejo-runner; # Added 2024-04-04
 
   foundationdb51 = throw "foundationdb51 is no longer maintained, use foundationdb71 instead"; # added 2023-06-06
   foundationdb52 = throw "foundationdb52 is no longer maintained, use foundationdb71 instead"; # added 2023-06-06
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5f7d1fa296bb..be910185bdb6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8484,8 +8484,6 @@ with pkgs;
 
   forgejo = callPackage ../applications/version-management/forgejo { };
 
-  forgejo-actions-runner = callPackage ../development/tools/continuous-integration/forgejo-actions-runner { };
-
   gokart = callPackage ../development/tools/gokart { };
 
   gl2ps = callPackage ../development/libraries/gl2ps { };
