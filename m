From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] goss: move to pkgs/by-name
Date: Sun, 24 Mar 2024 11:44:01 +0000
Message-ID: <298611.patch.0df8e366dc1c@nixpkgs.nixlore.dev>
In-Reply-To: <298611@nixpkgs.nixlore.dev>
References: <298611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298611/commits/0df8e366dc1ca41a6586102d9c01820f7adfff4f
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goss/package.nix | 74 ++++++++++++++++++++++++++++++++
 pkgs/tools/misc/goss/default.nix | 74 --------------------------------
 pkgs/top-level/all-packages.nix  |  2 -
 3 files changed, 74 insertions(+), 76 deletions(-)
 create mode 100644 pkgs/by-name/go/goss/package.nix
 delete mode 100644 pkgs/tools/misc/goss/default.nix

diff --git a/pkgs/by-name/go/goss/package.nix b/pkgs/by-name/go/goss/package.nix
new file mode 100644
index 000000000000..5501d07e134f
--- /dev/null
+++ b/pkgs/by-name/go/goss/package.nix
@@ -0,0 +1,74 @@
+{ bash
+, buildGoModule
+, fetchFromGitHub
+, getent
+, goss
+, lib
+, makeWrapper
+, nix-update-script
+, nixosTests
+, stdenv
+, systemd
+, testers
+}:
+
+buildGoModule rec {
+  pname = "goss";
+
+  # Don't forget to update dgoss to the same version.
+  version = "0.4.6";
+
+  src = fetchFromGitHub {
+    owner = "goss-org";
+    repo = pname;
+    rev = "refs/tags/v${version}";
+    hash = "sha256-4LJD70Y6nxRWdcaPe074iP2MVUMDgoTOwWbC1JecVcI=";
+  };
+
+  vendorHash = "sha256-5/vpoJZu/swNwQQXtW6wuEVCtOq6HsbFywuipaiwHfs=";
+
+  CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=v${version}"
+  ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postInstall = let
+    runtimeDependencies = [ bash getent ]
+      ++ lib.optionals stdenv.isLinux [ systemd ];
+  in ''
+    wrapProgram $out/bin/goss \
+      --prefix PATH : "${lib.makeBinPath runtimeDependencies}"
+  '';
+
+  passthru = {
+    tests = {
+      inherit (nixosTests) goss;
+      version = testers.testVersion {
+        command = "goss --version";
+        package = goss;
+        version = "v${version}";
+      };
+    };
+    updateScript = nix-update-script { };
+  };
+
+  meta = with lib; {
+    homepage = "https://github.com/goss-org/goss/";
+    changelog = "https://github.com/goss-org/goss/releases/tag/v${version}";
+    description = "Quick and easy server validation";
+    longDescription = ''
+      Goss is a YAML based serverspec alternative tool for validating a server’s configuration.
+      It eases the process of writing tests by allowing the user to generate tests from the current system state.
+      Once the test suite is written they can be executed, waited-on, or served as a health endpoint.
+    '';
+    license = licenses.asl20;
+    mainProgram = "goss";
+    maintainers = with maintainers; [ hyzual jk anthonyroussel ];
+    platforms = platforms.linux ++ platforms.darwin;
+  };
+}
diff --git a/pkgs/tools/misc/goss/default.nix b/pkgs/tools/misc/goss/default.nix
deleted file mode 100644
index 5501d07e134f..000000000000
--- a/pkgs/tools/misc/goss/default.nix
+++ /dev/null
@@ -1,74 +0,0 @@
-{ bash
-, buildGoModule
-, fetchFromGitHub
-, getent
-, goss
-, lib
-, makeWrapper
-, nix-update-script
-, nixosTests
-, stdenv
-, systemd
-, testers
-}:
-
-buildGoModule rec {
-  pname = "goss";
-
-  # Don't forget to update dgoss to the same version.
-  version = "0.4.6";
-
-  src = fetchFromGitHub {
-    owner = "goss-org";
-    repo = pname;
-    rev = "refs/tags/v${version}";
-    hash = "sha256-4LJD70Y6nxRWdcaPe074iP2MVUMDgoTOwWbC1JecVcI=";
-  };
-
-  vendorHash = "sha256-5/vpoJZu/swNwQQXtW6wuEVCtOq6HsbFywuipaiwHfs=";
-
-  CGO_ENABLED = 0;
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X main.version=v${version}"
-  ];
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  postInstall = let
-    runtimeDependencies = [ bash getent ]
-      ++ lib.optionals stdenv.isLinux [ systemd ];
-  in ''
-    wrapProgram $out/bin/goss \
-      --prefix PATH : "${lib.makeBinPath runtimeDependencies}"
-  '';
-
-  passthru = {
-    tests = {
-      inherit (nixosTests) goss;
-      version = testers.testVersion {
-        command = "goss --version";
-        package = goss;
-        version = "v${version}";
-      };
-    };
-    updateScript = nix-update-script { };
-  };
-
-  meta = with lib; {
-    homepage = "https://github.com/goss-org/goss/";
-    changelog = "https://github.com/goss-org/goss/releases/tag/v${version}";
-    description = "Quick and easy server validation";
-    longDescription = ''
-      Goss is a YAML based serverspec alternative tool for validating a server’s configuration.
-      It eases the process of writing tests by allowing the user to generate tests from the current system state.
-      Once the test suite is written they can be executed, waited-on, or served as a health endpoint.
-    '';
-    license = licenses.asl20;
-    mainProgram = "goss";
-    maintainers = with maintainers; [ hyzual jk anthonyroussel ];
-    platforms = platforms.linux ++ platforms.darwin;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 17593ac426f7..e876cf88f47c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5535,8 +5535,6 @@ with pkgs;
 
   godu = callPackage ../tools/misc/godu { };
 
-  goss = callPackage ../tools/misc/goss { };
-
   gosu = callPackage ../tools/misc/gosu { };
 
   gotify-cli = callPackage ../tools/misc/gotify-cli { };
