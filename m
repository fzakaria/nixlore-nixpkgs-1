From: "EOWNERDEAD" <eownerdead@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stylelint: init at 16.2.0
Date: Wed, 31 Jan 2024 20:00:03 +0000
Message-ID: <285348.patch.3f9cd38c38a2@nixpkgs.nixlore.dev>
In-Reply-To: <285348@nixpkgs.nixlore.dev>
References: <285348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285348/commits/3f9cd38c38a26a0c1830ad25671ff940912d784d
X-GitHub-Login: eownerdead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../st/stylelint/extensions/default.nix       |  6 +++
 .../stylelint-config-clean-order/package.nix  | 25 ++++++++++
 .../stylelint-config-standard/package.nix     | 25 ++++++++++
 pkgs/by-name/st/stylelint/package.nix         | 48 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 5 files changed, 105 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/st/stylelint/extensions/default.nix
 create mode 100644 pkgs/by-name/st/stylelint/extensions/stylelint-config-clean-order/package.nix
 create mode 100644 pkgs/by-name/st/stylelint/extensions/stylelint-config-standard/package.nix
 create mode 100644 pkgs/by-name/st/stylelint/package.nix

diff --git a/pkgs/by-name/st/stylelint/extensions/default.nix b/pkgs/by-name/st/stylelint/extensions/default.nix
new file mode 100644
index 000000000000..20693ba42ec4
--- /dev/null
+++ b/pkgs/by-name/st/stylelint/extensions/default.nix
@@ -0,0 +1,6 @@
+{ pkgs }: {
+  stylelint-config-standard =
+    pkgs.callPackage ./stylelint-config-standard/package.nix { };
+  stylelint-config-clean-order =
+    pkgs.callPackage ./stylelint-config-clean-order/package.nix { };
+}
diff --git a/pkgs/by-name/st/stylelint/extensions/stylelint-config-clean-order/package.nix b/pkgs/by-name/st/stylelint/extensions/stylelint-config-clean-order/package.nix
new file mode 100644
index 000000000000..2a79b0fcf3b1
--- /dev/null
+++ b/pkgs/by-name/st/stylelint/extensions/stylelint-config-clean-order/package.nix
@@ -0,0 +1,25 @@
+{ lib, buildNpmPackage, fetchFromGitHub }:
+buildNpmPackage rec {
+  pname = "stylelint-config-clean-order";
+  version = "5.4.0";
+
+  src = fetchFromGitHub {
+    owner = "kutsan";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-I8fBJFSS74FyA77IYWfTWlgEVwLMsHekmMOCaJcbH4E=";
+  };
+
+  dontNpmBuild = true;
+  npmDepsHash = "sha256-b3lxKp+mK3wZUrks3nzcNjW/MNZTS3VH+eyJYsEK2hc=";
+  npmFlags = [ "--legacy-peer-deps" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/kutsan/stylelint-config-clean-order";
+    description = "A clean and complete config for stylelint-order";
+    license = licenses.mit;
+    maintainers = with maintainers; [ eownerdead ];
+    platforms = platforms.all;
+  };
+}
+
diff --git a/pkgs/by-name/st/stylelint/extensions/stylelint-config-standard/package.nix b/pkgs/by-name/st/stylelint/extensions/stylelint-config-standard/package.nix
new file mode 100644
index 000000000000..78cebbdf9a58
--- /dev/null
+++ b/pkgs/by-name/st/stylelint/extensions/stylelint-config-standard/package.nix
@@ -0,0 +1,25 @@
+{ lib, buildNpmPackage, fetchFromGitHub }:
+buildNpmPackage rec {
+  pname = "stylelint-config-standard";
+  version = "36.0.0";
+
+  src = fetchFromGitHub {
+    owner = "stylelint";
+    repo = pname;
+    rev = version;
+    hash = "sha256-5uW11/LXfjII1IKTYazcdL/GqxCvJpp6Jq7cOFn45JI=";
+  };
+
+  dontNpmBuild = true;
+  npmDepsHash = "sha256-jLDLDSG0HjKmSj5cTee4LF1aJnqJqpKX+WI9J1/6vHo=";
+  npmFlags = [ "--legacy-peer-deps" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/stylelint/stylelint-config-standard";
+    description = "The standard shareable config for Stylelint";
+    license = licenses.mit;
+    maintainers = with maintainers; [ eownerdead ];
+    platforms = platforms.all;
+  };
+}
+
diff --git a/pkgs/by-name/st/stylelint/package.nix b/pkgs/by-name/st/stylelint/package.nix
new file mode 100644
index 000000000000..793be8f64830
--- /dev/null
+++ b/pkgs/by-name/st/stylelint/package.nix
@@ -0,0 +1,48 @@
+{ lib
+, pkgs
+, writeShellScriptBin
+, makeWrapper
+, buildNpmPackage
+, fetchFromGitHub
+}:
+let
+  env = f:
+    writeShellScriptBin "stylelint" ''
+      export NODE_PATH="$NODE_PATH:${
+        lib.makeSearchPath "lib/node_modules"
+        ([ stylelint ] ++ (f stylelint.extensions))
+      }"
+
+      exec ${stylelint}/bin/stylelint "$@"
+    '';
+
+  stylelint = buildNpmPackage rec {
+    pname = "stylelint";
+    version = "16.2.0";
+
+    src = fetchFromGitHub {
+      owner = "stylelint";
+      repo = pname;
+      rev = version;
+      hash = "sha256-l7+Pd+H/JOKK/sIt0FwDU69t/dWUNhI+JnkBk9MSTtg=";
+    };
+
+    npmDepsHash = "sha256-F4XSp6s4VHZdHAeGfY/XHK6+PSpNi3ZMzFKRK6eQ+Uw=";
+
+    meta = with lib; {
+      homepage = "https://stylelint.io/";
+      description =
+        "A mighty CSS linter that helps you avoid errors and enforce conventions";
+      license = licenses.mit;
+      maintainers = with maintainers; [ eownerdead ];
+      mainProgram = "stylelint";
+      platforms = platforms.all;
+    };
+
+    passthru = {
+      extensions = import ./extensions { inherit pkgs; };
+      withExtensions = env;
+    };
+  };
+in
+stylelint
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 27b036770cde..bda0cd69d976 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19914,7 +19914,7 @@ with pkgs;
 
   strace-analyzer = callPackage ../development/tools/misc/strace-analyzer { };
 
-  stylelint = callPackage ../development/tools/analysis/stylelint { };
+  stylelintExtensions = stylelint.extensions;
 
   stylua = callPackage ../development/tools/stylua { };
 
