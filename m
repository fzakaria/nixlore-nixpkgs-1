From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/35] bundix: move to by-name
Date: Thu, 25 Jul 2024 20:39:55 +0000
Message-ID: <329997.patch.ec7188d73d95@nixpkgs.nixlore.dev>
In-Reply-To: <329997@nixpkgs.nixlore.dev>
References: <329997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329997/commits/ec7188d73d959d4cad5342db6114d5ac176b7adc
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bundix/package.nix            | 49 +++++++++++++++++++
 .../ruby-modules/bundix/default.nix           | 49 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 49 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/by-name/bu/bundix/package.nix
 delete mode 100644 pkgs/development/ruby-modules/bundix/default.nix

diff --git a/pkgs/by-name/bu/bundix/package.nix b/pkgs/by-name/bu/bundix/package.nix
new file mode 100644
index 000000000000..f324ebecda61
--- /dev/null
+++ b/pkgs/by-name/bu/bundix/package.nix
@@ -0,0 +1,49 @@
+{ buildRubyGem
+, fetchFromGitHub
+, makeWrapper
+, lib
+, bundler
+, nix
+, nix-prefetch-git
+}:
+
+buildRubyGem rec {
+  inherit (bundler) ruby;
+
+  name = "${gemName}-${version}";
+  gemName = "bundix";
+  version = "2.5.2";
+
+  src = fetchFromGitHub {
+    owner = "nix-community";
+    repo = "bundix";
+    rev = version;
+    sha256 = "sha256-QnNdseCSwQYhO/ybzWsflMEk68TMgPU3HqXJ7av3SHE=";
+  };
+
+  buildInputs = [ ruby bundler ];
+  nativeBuildInputs = [ makeWrapper ];
+
+  preFixup = ''
+    wrapProgram $out/bin/bundix \
+                --prefix PATH : "${nix.out}/bin" \
+                --prefix PATH : "${nix-prefetch-git.out}/bin" \
+                --prefix PATH : "${bundler.out}/bin" \
+                --set GEM_HOME "${bundler}/${bundler.ruby.gemPath}" \
+                --set GEM_PATH "${bundler}/${bundler.ruby.gemPath}"
+  '';
+
+  meta = {
+    description = "Creates Nix packages from Gemfiles";
+    longDescription = ''
+      This is a tool that converts Gemfile.lock files to nix expressions.
+
+      The output is then usable by the bundlerEnv derivation to list all the
+      dependencies of a ruby package.
+    '';
+    homepage = "https://github.com/nix-community/bundix";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ manveru zimbatm ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/development/ruby-modules/bundix/default.nix b/pkgs/development/ruby-modules/bundix/default.nix
deleted file mode 100644
index f324ebecda61..000000000000
--- a/pkgs/development/ruby-modules/bundix/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{ buildRubyGem
-, fetchFromGitHub
-, makeWrapper
-, lib
-, bundler
-, nix
-, nix-prefetch-git
-}:
-
-buildRubyGem rec {
-  inherit (bundler) ruby;
-
-  name = "${gemName}-${version}";
-  gemName = "bundix";
-  version = "2.5.2";
-
-  src = fetchFromGitHub {
-    owner = "nix-community";
-    repo = "bundix";
-    rev = version;
-    sha256 = "sha256-QnNdseCSwQYhO/ybzWsflMEk68TMgPU3HqXJ7av3SHE=";
-  };
-
-  buildInputs = [ ruby bundler ];
-  nativeBuildInputs = [ makeWrapper ];
-
-  preFixup = ''
-    wrapProgram $out/bin/bundix \
-                --prefix PATH : "${nix.out}/bin" \
-                --prefix PATH : "${nix-prefetch-git.out}/bin" \
-                --prefix PATH : "${bundler.out}/bin" \
-                --set GEM_HOME "${bundler}/${bundler.ruby.gemPath}" \
-                --set GEM_PATH "${bundler}/${bundler.ruby.gemPath}"
-  '';
-
-  meta = {
-    description = "Creates Nix packages from Gemfiles";
-    longDescription = ''
-      This is a tool that converts Gemfile.lock files to nix expressions.
-
-      The output is then usable by the bundlerEnv derivation to list all the
-      dependencies of a ruby package.
-    '';
-    homepage = "https://github.com/nix-community/bundix";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ manveru zimbatm ];
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 21d42b0dff17..4b3e3d7218db 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17244,7 +17244,6 @@ with pkgs;
     inherit (darwin) DarwinTools autoSignDarwinBinariesHook;
     inherit (darwin.apple_sdk.frameworks) CoreServices;
   };
-  bundix = callPackage ../development/ruby-modules/bundix { };
   bundler = callPackage ../development/ruby-modules/bundler { };
   bundlerEnv = callPackage ../development/ruby-modules/bundler-env { };
   bundlerApp = callPackage ../development/ruby-modules/bundler-app { };
