From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cowsay: move to pkgs/by-name
Date: Tue, 13 Aug 2024 19:28:22 +0000
Message-ID: <334458.patch.187272024e93@nixpkgs.nixlore.dev>
In-Reply-To: <334458@nixpkgs.nixlore.dev>
References: <334458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334458/commits/187272024e93b7da3898aaa1d0a7606162ec99f4
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cowsay/package.nix | 58 ++++++++++++++++++++++++++++++
 pkgs/tools/misc/cowsay/default.nix | 58 ------------------------------
 pkgs/top-level/all-packages.nix    |  2 --
 3 files changed, 58 insertions(+), 60 deletions(-)
 create mode 100644 pkgs/by-name/co/cowsay/package.nix
 delete mode 100644 pkgs/tools/misc/cowsay/default.nix

diff --git a/pkgs/by-name/co/cowsay/package.nix b/pkgs/by-name/co/cowsay/package.nix
new file mode 100644
index 000000000000..b3a4cd87cb1c
--- /dev/null
+++ b/pkgs/by-name/co/cowsay/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  fetchFromGitHub,
+  makeWrapper,
+  nix-update-script,
+  perl,
+  stdenv,
+  testers,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cowsay";
+  version = "3.8.1";
+
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "cowsay-org";
+    repo = "cowsay";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-4y+k1CzgTFq48g9gCzPTHdQFf3zgGTBm6tZTEXb7uTU=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  buildInputs = [ perl ];
+
+  makeFlags = [ "prefix=${placeholder "out"}" ];
+
+  postInstall = ''
+    wrapProgram $out/bin/cowsay \
+      --suffix COWPATH : $out/share/cowsay/cows
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      command = "cowsay --version";
+    };
+  };
+
+  meta = with lib; {
+    description = "Program which generates ASCII pictures of a cow with a message";
+    homepage = "https://cowsay.diamonds";
+    changelog = "https://github.com/cowsay-org/cowsay/releases/tag/v${finalAttrs.version}";
+    license = licenses.gpl3Only;
+    platforms = platforms.all;
+    maintainers = with maintainers; [
+      rob
+      anthonyroussel
+    ];
+    mainProgram = "cowsay";
+  };
+})
diff --git a/pkgs/tools/misc/cowsay/default.nix b/pkgs/tools/misc/cowsay/default.nix
deleted file mode 100644
index b3a4cd87cb1c..000000000000
--- a/pkgs/tools/misc/cowsay/default.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  makeWrapper,
-  nix-update-script,
-  perl,
-  stdenv,
-  testers,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "cowsay";
-  version = "3.8.1";
-
-  outputs = [
-    "out"
-    "man"
-  ];
-
-  src = fetchFromGitHub {
-    owner = "cowsay-org";
-    repo = "cowsay";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-4y+k1CzgTFq48g9gCzPTHdQFf3zgGTBm6tZTEXb7uTU=";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  buildInputs = [ perl ];
-
-  makeFlags = [ "prefix=${placeholder "out"}" ];
-
-  postInstall = ''
-    wrapProgram $out/bin/cowsay \
-      --suffix COWPATH : $out/share/cowsay/cows
-  '';
-
-  passthru = {
-    updateScript = nix-update-script { };
-    tests.version = testers.testVersion {
-      package = finalAttrs.finalPackage;
-      command = "cowsay --version";
-    };
-  };
-
-  meta = with lib; {
-    description = "Program which generates ASCII pictures of a cow with a message";
-    homepage = "https://cowsay.diamonds";
-    changelog = "https://github.com/cowsay-org/cowsay/releases/tag/v${finalAttrs.version}";
-    license = licenses.gpl3Only;
-    platforms = platforms.all;
-    maintainers = with maintainers; [
-      rob
-      anthonyroussel
-    ];
-    mainProgram = "cowsay";
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index af96e0487b56..fc458e647a88 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4551,8 +4551,6 @@ with pkgs;
 
   corosync = callPackage ../servers/corosync { };
 
-  cowsay = callPackage ../tools/misc/cowsay { };
-
   fw-ectool = callPackage ../os-specific/linux/fw-ectool { };
 
   chayang = callPackage ../tools/wayland/chayang { };
