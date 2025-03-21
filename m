From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] snac2: move to `pkgs/by-name`
Date: Fri, 21 Mar 2025 08:19:39 +0000
Message-ID: <391755.patch.5957a5f245c0@nixpkgs.nixlore.dev>
In-Reply-To: <391755@nixpkgs.nixlore.dev>
References: <391755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391755/commits/5957a5f245c0069b901a5b9abac6cbde0e8f216c
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snac2/package.nix | 55 +++++++++++++++++++++++++++++++
 pkgs/servers/snac2/default.nix    | 55 -------------------------------
 pkgs/top-level/all-packages.nix   |  2 --
 3 files changed, 55 insertions(+), 57 deletions(-)
 create mode 100644 pkgs/by-name/sn/snac2/package.nix
 delete mode 100644 pkgs/servers/snac2/default.nix

diff --git a/pkgs/by-name/sn/snac2/package.nix b/pkgs/by-name/sn/snac2/package.nix
new file mode 100644
index 000000000000..7a12b94f9168
--- /dev/null
+++ b/pkgs/by-name/sn/snac2/package.nix
@@ -0,0 +1,55 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitea,
+  curl,
+  openssl,
+  nix-update-script,
+  testers,
+  snac2,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "snac2";
+  version = "2.73";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "grunfink";
+    repo = pname;
+    rev = version;
+    hash = "sha256-5LKDwp5f5BWhm+9uVBlv3mJpLLQ+ETP9lcRXlfD579Y=";
+  };
+
+  buildInputs = [
+    curl
+    openssl
+  ];
+
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  env.NIX_CFLAGS_COMPILE = toString (
+    lib.optionals stdenv.hostPlatform.isDarwin [
+      "-Dst_mtim=st_mtimespec"
+      "-Dst_ctim=st_ctimespec"
+    ]
+  );
+
+  passthru = {
+    tests.version = testers.testVersion {
+      package = snac2;
+      command = "${meta.mainProgram} || true";
+    };
+    updateScript = nix-update-script { };
+  };
+
+  meta = with lib; {
+    homepage = "https://codeberg.org/grunfink/snac2";
+    description = "Simple, minimalistic ActivityPub instance (2.x, C)";
+    changelog = "https://codeberg.org/grunfink/snac2/src/tag/${version}/RELEASE_NOTES.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ misuzu ];
+    platforms = platforms.unix;
+    mainProgram = "snac";
+  };
+}
diff --git a/pkgs/servers/snac2/default.nix b/pkgs/servers/snac2/default.nix
deleted file mode 100644
index 7a12b94f9168..000000000000
--- a/pkgs/servers/snac2/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitea,
-  curl,
-  openssl,
-  nix-update-script,
-  testers,
-  snac2,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "snac2";
-  version = "2.73";
-
-  src = fetchFromGitea {
-    domain = "codeberg.org";
-    owner = "grunfink";
-    repo = pname;
-    rev = version;
-    hash = "sha256-5LKDwp5f5BWhm+9uVBlv3mJpLLQ+ETP9lcRXlfD579Y=";
-  };
-
-  buildInputs = [
-    curl
-    openssl
-  ];
-
-  makeFlags = [ "PREFIX=$(out)" ];
-
-  env.NIX_CFLAGS_COMPILE = toString (
-    lib.optionals stdenv.hostPlatform.isDarwin [
-      "-Dst_mtim=st_mtimespec"
-      "-Dst_ctim=st_ctimespec"
-    ]
-  );
-
-  passthru = {
-    tests.version = testers.testVersion {
-      package = snac2;
-      command = "${meta.mainProgram} || true";
-    };
-    updateScript = nix-update-script { };
-  };
-
-  meta = with lib; {
-    homepage = "https://codeberg.org/grunfink/snac2";
-    description = "Simple, minimalistic ActivityPub instance (2.x, C)";
-    changelog = "https://codeberg.org/grunfink/snac2/src/tag/${version}/RELEASE_NOTES.md";
-    license = licenses.mit;
-    maintainers = with maintainers; [ misuzu ];
-    platforms = platforms.unix;
-    mainProgram = "snac";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3c0963d06bed..2daf3aab23c8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10437,8 +10437,6 @@ with pkgs;
     scheme = guile;
   };
 
-  snac2 = darwin.apple_sdk_11_0.callPackage ../servers/snac2 { };
-
   soapyairspy = callPackage ../applications/radio/soapyairspy {
     inherit (darwin) libobjc;
     inherit (darwin.apple_sdk.frameworks) IOKit Security;
