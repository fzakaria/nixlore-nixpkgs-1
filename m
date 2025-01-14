From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] netlify-cli: pkgs/by-name
Date: Tue, 14 Jan 2025 14:33:46 +0000
Message-ID: <373752.patch.aaee9765ba08@nixpkgs.nixlore.dev>
In-Reply-To: <373752@nixpkgs.nixlore.dev>
References: <373752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373752/commits/aaee9765ba08066eb10f369fe5f2a65664e3d8cc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netlify-cli/package.nix      | 43 ++++++++++++++++++
 pkgs/by-name/ne/netlify-cli/test.nix         | 46 ++++++++++++++++++++
 pkgs/development/web/netlify-cli/default.nix | 43 ------------------
 pkgs/development/web/netlify-cli/test.nix    | 46 --------------------
 pkgs/top-level/all-packages.nix              |  2 +-
 5 files changed, 90 insertions(+), 90 deletions(-)
 create mode 100644 pkgs/by-name/ne/netlify-cli/package.nix
 create mode 100644 pkgs/by-name/ne/netlify-cli/test.nix
 delete mode 100644 pkgs/development/web/netlify-cli/default.nix
 delete mode 100644 pkgs/development/web/netlify-cli/test.nix

diff --git a/pkgs/by-name/ne/netlify-cli/package.nix b/pkgs/by-name/ne/netlify-cli/package.nix
new file mode 100644
index 000000000000..f766204b4477
--- /dev/null
+++ b/pkgs/by-name/ne/netlify-cli/package.nix
@@ -0,0 +1,43 @@
+{
+  buildNpmPackage,
+  callPackage,
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  nodejs,
+  pkg-config,
+  vips,
+}:
+
+buildNpmPackage rec {
+  pname = "netlify-cli";
+  version = "18.0.0";
+
+  src = fetchFromGitHub {
+    owner = "netlify";
+    repo = "cli";
+    tag = "v${version}";
+    hash = "sha256-LGnFVg7c+CMgjxkVdy/rdoo6uU5HaOwGKRDHRe5Hz3Y=";
+  };
+
+  npmDepsHash = "sha256-ONLkCbmmY45/sRwaGUWhA187YVtCcdPVnD7ZMFoQ2Y0=";
+
+  inherit nodejs;
+
+  buildInputs = [ vips ];
+  nativeBuildInputs = [ pkg-config ];
+
+  passthru = {
+    tests.test = callPackage ./test.nix { };
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Netlify command line tool";
+    homepage = "https://github.com/netlify/cli";
+    changelog = "https://github.com/netlify/cli/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ roberth ];
+    mainProgram = "netlify";
+  };
+}
diff --git a/pkgs/by-name/ne/netlify-cli/test.nix b/pkgs/by-name/ne/netlify-cli/test.nix
new file mode 100644
index 000000000000..5c2608fb094c
--- /dev/null
+++ b/pkgs/by-name/ne/netlify-cli/test.nix
@@ -0,0 +1,46 @@
+{
+  curl,
+  darwin,
+  lib,
+  netlify-cli,
+  runCommand,
+  stdenv,
+}:
+
+runCommand "netlify-cli-test"
+  {
+    nativeBuildInputs =
+      [
+        netlify-cli
+        curl
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isDarwin [
+        darwin.ps
+      ];
+    meta.timeout = 600;
+  }
+  ''
+    mkdir home
+    export HOME=$PWD/home
+
+    # Create a simple site
+    echo '<h1>hi</h1>' >index.html
+    echo '/with-redirect /' >_redirects
+
+    # Start a local server and wait for it to respond
+    netlify dev --offline --port 8888 2>&1 | tee log &
+    sleep 0.1 || true
+    for (( i=0; i<300; i++ )); do
+      if grep --ignore-case 'Server now ready' <log; then
+        break
+      else
+        sleep 1
+      fi
+    done
+
+    # Test the local server
+    curl -L http://localhost:8888/with-redirect | grep '<h1>hi</h1>'
+
+    # Success
+    touch $out
+  ''
diff --git a/pkgs/development/web/netlify-cli/default.nix b/pkgs/development/web/netlify-cli/default.nix
deleted file mode 100644
index f766204b4477..000000000000
--- a/pkgs/development/web/netlify-cli/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  buildNpmPackage,
-  callPackage,
-  fetchFromGitHub,
-  lib,
-  nix-update-script,
-  nodejs,
-  pkg-config,
-  vips,
-}:
-
-buildNpmPackage rec {
-  pname = "netlify-cli";
-  version = "18.0.0";
-
-  src = fetchFromGitHub {
-    owner = "netlify";
-    repo = "cli";
-    tag = "v${version}";
-    hash = "sha256-LGnFVg7c+CMgjxkVdy/rdoo6uU5HaOwGKRDHRe5Hz3Y=";
-  };
-
-  npmDepsHash = "sha256-ONLkCbmmY45/sRwaGUWhA187YVtCcdPVnD7ZMFoQ2Y0=";
-
-  inherit nodejs;
-
-  buildInputs = [ vips ];
-  nativeBuildInputs = [ pkg-config ];
-
-  passthru = {
-    tests.test = callPackage ./test.nix { };
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    description = "Netlify command line tool";
-    homepage = "https://github.com/netlify/cli";
-    changelog = "https://github.com/netlify/cli/blob/v${version}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ roberth ];
-    mainProgram = "netlify";
-  };
-}
diff --git a/pkgs/development/web/netlify-cli/test.nix b/pkgs/development/web/netlify-cli/test.nix
deleted file mode 100644
index 5c2608fb094c..000000000000
--- a/pkgs/development/web/netlify-cli/test.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  curl,
-  darwin,
-  lib,
-  netlify-cli,
-  runCommand,
-  stdenv,
-}:
-
-runCommand "netlify-cli-test"
-  {
-    nativeBuildInputs =
-      [
-        netlify-cli
-        curl
-      ]
-      ++ lib.optionals stdenv.hostPlatform.isDarwin [
-        darwin.ps
-      ];
-    meta.timeout = 600;
-  }
-  ''
-    mkdir home
-    export HOME=$PWD/home
-
-    # Create a simple site
-    echo '<h1>hi</h1>' >index.html
-    echo '/with-redirect /' >_redirects
-
-    # Start a local server and wait for it to respond
-    netlify dev --offline --port 8888 2>&1 | tee log &
-    sleep 0.1 || true
-    for (( i=0; i<300; i++ )); do
-      if grep --ignore-case 'Server now ready' <log; then
-        break
-      else
-        sleep 1
-      fi
-    done
-
-    # Test the local server
-    curl -L http://localhost:8888/with-redirect | grep '<h1>hi</h1>'
-
-    # Success
-    touch $out
-  ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 68b022b96e8f..621b25388512 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4340,7 +4340,7 @@ with pkgs;
     };
   });
 
-  netlify-cli = callPackage ../development/web/netlify-cli {
+  netlify-cli = callPackage ../by-name/ne/netlify-cli/package.nix {
     nodejs = nodejs_20;
   };
 
