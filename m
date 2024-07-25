From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/35] goreman: move to by-name
Date: Thu, 25 Jul 2024 20:39:45 +0000
Message-ID: <329997.patch.4cfef992fa85@nixpkgs.nixlore.dev>
In-Reply-To: <329997@nixpkgs.nixlore.dev>
References: <329997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329997/commits/4cfef992fa857e2a5f56b89f574016e981085950
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goreman/package.nix   | 30 +++++++++++++++++++++++++++
 pkgs/tools/system/goreman/default.nix | 30 ---------------------------
 pkgs/top-level/all-packages.nix       |  1 -
 3 files changed, 30 insertions(+), 31 deletions(-)
 create mode 100644 pkgs/by-name/go/goreman/package.nix
 delete mode 100644 pkgs/tools/system/goreman/default.nix

diff --git a/pkgs/by-name/go/goreman/package.nix b/pkgs/by-name/go/goreman/package.nix
new file mode 100644
index 000000000000..5b83b1885bc7
--- /dev/null
+++ b/pkgs/by-name/go/goreman/package.nix
@@ -0,0 +1,30 @@
+{ lib, buildGoModule, fetchFromGitHub, testers, goreman }:
+
+buildGoModule rec {
+  pname = "goreman";
+  version = "0.3.15";
+
+  src = fetchFromGitHub {
+    owner = "mattn";
+    repo = "goreman";
+    rev = "v${version}";
+    sha256 = "sha256-Z6b245tC6UsTaHTTlKEFH0egb5z8HTmv/554nkileng=";
+  };
+
+  vendorHash = "sha256-Qbi2GfBrVLFbH9SMZOd1JqvD/afkrVOjU4ECkFK+dFA=";
+
+  ldflags = [ "-s" "-w" ];
+
+  passthru.tests.version = testers.testVersion {
+    package = goreman;
+    command = "goreman version";
+  };
+
+  meta = with lib; {
+    description = "foreman clone written in go language";
+    mainProgram = "goreman";
+    homepage = "https://github.com/mattn/goreman";
+    license = licenses.mit;
+    maintainers = with maintainers; [ zimbatm ];
+  };
+}
diff --git a/pkgs/tools/system/goreman/default.nix b/pkgs/tools/system/goreman/default.nix
deleted file mode 100644
index 5b83b1885bc7..000000000000
--- a/pkgs/tools/system/goreman/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub, testers, goreman }:
-
-buildGoModule rec {
-  pname = "goreman";
-  version = "0.3.15";
-
-  src = fetchFromGitHub {
-    owner = "mattn";
-    repo = "goreman";
-    rev = "v${version}";
-    sha256 = "sha256-Z6b245tC6UsTaHTTlKEFH0egb5z8HTmv/554nkileng=";
-  };
-
-  vendorHash = "sha256-Qbi2GfBrVLFbH9SMZOd1JqvD/afkrVOjU4ECkFK+dFA=";
-
-  ldflags = [ "-s" "-w" ];
-
-  passthru.tests.version = testers.testVersion {
-    package = goreman;
-    command = "goreman version";
-  };
-
-  meta = with lib; {
-    description = "foreman clone written in go language";
-    mainProgram = "goreman";
-    homepage = "https://github.com/mattn/goreman";
-    license = licenses.mit;
-    maintainers = with maintainers; [ zimbatm ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 81840eb63c67..bee49333e0b8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18352,7 +18352,6 @@ with pkgs;
   fly = callPackage ../development/tools/continuous-integration/fly { };
 
   foreman = callPackage ../tools/system/foreman { };
-  goreman = callPackage ../tools/system/goreman { };
 
   fprettify = callPackage ../development/tools/fprettify { };
 
