From: "Ryan Cao" <70191398+ryanccn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gen-license: 0.1.2 -> 0.1.4
Date: Thu, 20 Jun 2024 08:03:01 +0000
Message-ID: <321190.patch.5877cd8c9f47@nixpkgs.nixlore.dev>
In-Reply-To: <321190@nixpkgs.nixlore.dev>
References: <321190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321190/commits/5877cd8c9f47ca7315389054b00e056cd6294536
X-GitHub-Login: ryanccn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gen-license/package.nix       | 32 +++++++++++++++++++
 .../development/tools/gen-license/default.nix | 28 ----------------
 pkgs/top-level/all-packages.nix               |  4 ---
 3 files changed, 32 insertions(+), 32 deletions(-)
 create mode 100644 pkgs/by-name/ge/gen-license/package.nix
 delete mode 100644 pkgs/development/tools/gen-license/default.nix

diff --git a/pkgs/by-name/ge/gen-license/package.nix b/pkgs/by-name/ge/gen-license/package.nix
new file mode 100644
index 000000000000..fc6200797d86
--- /dev/null
+++ b/pkgs/by-name/ge/gen-license/package.nix
@@ -0,0 +1,32 @@
+{ lib
+, stdenv
+, rustPlatform
+, fetchFromGitHub
+, darwin
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "gen-license";
+  version = "0.1.4";
+
+  src = fetchFromGitHub {
+    owner = "nexxeln";
+    repo = "license-generator";
+    rev = "${version}";
+    hash = "sha256-VOmt8JXd2+ykhkhupv/I4RfXz9P0eEesW3JGAoXStUI=";
+  };
+
+  cargoHash = "sha256-TEsWACxEs4eJ8rO4RnKJWpwT1KcDoBEGftHSJt4YXVw=";
+
+  buildInputs = lib.optionals stdenv.isDarwin [
+    darwin.apple_sdk.frameworks.Security
+  ];
+
+  meta = with lib; {
+    description = "Create licenses for your projects right from your terminal";
+    mainProgram = "gen-license";
+    homepage = "https://github.com/nexxeln/license-generator";
+    license = licenses.mit;
+    maintainers = [ maintainers.ryanccn ];
+  };
+}
diff --git a/pkgs/development/tools/gen-license/default.nix b/pkgs/development/tools/gen-license/default.nix
deleted file mode 100644
index d875574ab04a..000000000000
--- a/pkgs/development/tools/gen-license/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ lib
-, stdenv
-, rustPlatform
-, fetchCrate
-, Security
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "gen-license";
-  version = "0.1.2";
-
-  src = fetchCrate {
-    inherit pname version;
-    hash = "sha256-YZcycLQ436cjr2YTT7TEyMdeLTOl9oEfa5x3lgnnYyo=";
-  };
-
-  cargoHash = "sha256-2PT20eoXxBPhGsmHlEEGE2ZDyhyrD7tFdwnn3khjKNo=";
-
-  buildInputs = lib.optional stdenv.isDarwin Security;
-
-  meta = with lib; {
-    description = "Create licenses for your projects right from your terminal";
-    mainProgram = "gen-license";
-    homepage = "https://github.com/nexxeln/license-generator";
-    license = licenses.mit;
-    maintainers = [ maintainers.ryanccn ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c12c64eac07b..79f9d4adab0c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1743,10 +1743,6 @@ with pkgs;
 
   gen6dns = callPackage ../tools/networking/gen6dns { };
 
-  gen-license = callPackage ../development/tools/gen-license {
-    inherit (darwin.apple_sdk.frameworks) Security;
-  };
-
   github-copilot-cli = callPackage ../tools/misc/github-copilot-cli { };
 
   # This is to workaround gfal2-python broken against Python 3.12 or later.
