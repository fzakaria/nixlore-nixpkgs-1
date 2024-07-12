From: "Arik Grahl" <mail@arik-grahl.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafterm, konf, octosql, promql: move to by-name hierarchy
Date: Fri, 12 Jul 2024 15:00:45 +0000
Message-ID: <326577.patch.c8b473aa97d3@nixpkgs.nixlore.dev>
In-Reply-To: <326577@nixpkgs.nixlore.dev>
References: <326577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326577/commits/c8b473aa97d3cbbdf2abd910a0cfaddc0c5b6b04
X-GitHub-Login: arikgrahl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grafterm/package.nix    | 28 ++++++++++++++++++++++
 pkgs/by-name/ko/konf/package.nix        | 28 ++++++++++++++++++++++
 pkgs/by-name/oc/octosql/package.nix     | 32 +++++++++++++++++++++++++
 pkgs/by-name/pr/promql-cli/package.nix  | 32 +++++++++++++++++++++++++
 pkgs/development/tools/konf/default.nix | 28 ----------------------
 pkgs/tools/misc/grafterm/default.nix    | 28 ----------------------
 pkgs/tools/misc/octosql/default.nix     | 32 -------------------------
 pkgs/tools/misc/promql-cli/default.nix  | 32 -------------------------
 pkgs/top-level/all-packages.nix         |  8 -------
 9 files changed, 120 insertions(+), 128 deletions(-)
 create mode 100644 pkgs/by-name/gr/grafterm/package.nix
 create mode 100644 pkgs/by-name/ko/konf/package.nix
 create mode 100644 pkgs/by-name/oc/octosql/package.nix
 create mode 100644 pkgs/by-name/pr/promql-cli/package.nix
 delete mode 100644 pkgs/development/tools/konf/default.nix
 delete mode 100644 pkgs/tools/misc/grafterm/default.nix
 delete mode 100644 pkgs/tools/misc/octosql/default.nix
 delete mode 100644 pkgs/tools/misc/promql-cli/default.nix

diff --git a/pkgs/by-name/gr/grafterm/package.nix b/pkgs/by-name/gr/grafterm/package.nix
new file mode 100644
index 000000000000..a15ab6e5ed0f
--- /dev/null
+++ b/pkgs/by-name/gr/grafterm/package.nix
@@ -0,0 +1,28 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+  pname = "grafterm";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "slok";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-0pM36rAmwx/P1KAlmVaGoSj8eb9JucYycNC2R867dVo=";
+  };
+
+  vendorHash = "sha256-veg5B68AQhkSZg8YA/e4FbqJNG0YGwnUQFsAdscz0QI=";
+
+  ldflags = [ "-s" "-w" "-X main.Version=${version}" ];
+
+  meta = with lib; {
+    description = "Command-line tool for rendering metrics dashboards inspired by Grafana";
+    homepage = "https://github.com/slok/grafterm";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ arikgrahl ];
+    mainProgram = "grafterm";
+  };
+}
diff --git a/pkgs/by-name/ko/konf/package.nix b/pkgs/by-name/ko/konf/package.nix
new file mode 100644
index 000000000000..dcba4474f0d3
--- /dev/null
+++ b/pkgs/by-name/ko/konf/package.nix
@@ -0,0 +1,28 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+  pname = "konf";
+  version = "0.7.0";
+
+  src = fetchFromGitHub {
+    owner = "SimonTheLeg";
+    repo = "konf-go";
+    rev = "v${version}";
+    hash = "sha256-GSrR2uLeGodmE1egRtvTyWhJckYUnI97n7dnmjPvu3k=";
+  };
+
+  vendorHash = "sha256-sB3j19HrTtaRqNcooqNy8vBvuzxxyGDa7MOtiGoVgN8=";
+
+  ldflags = [ "-s" "-w" ];
+
+  meta = with lib; {
+    description = "Lightweight and blazing fast kubeconfig manager which allows to use different kubeconfigs at the same time";
+    mainProgram = "konf-go";
+    homepage = "https://github.com/SimonTheLeg/konf-go";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ arikgrahl ];
+  };
+}
diff --git a/pkgs/by-name/oc/octosql/package.nix b/pkgs/by-name/oc/octosql/package.nix
new file mode 100644
index 000000000000..675375cb0941
--- /dev/null
+++ b/pkgs/by-name/oc/octosql/package.nix
@@ -0,0 +1,32 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+  pname = "octosql";
+  version = "0.13.0";
+
+  src = fetchFromGitHub {
+    owner  = "cube2222";
+    repo   = pname;
+    rev    = "v${version}";
+    sha256 = "sha256-kzbIts5d2KmFfaAnOdpIXI1fiqBYXe5t981g4Uyk/cc=";
+  };
+
+  vendorHash = "sha256-p/2UsvxxywQKtk/9wDa5fjS0z6xLLzDONuQ5AtnUonk=";
+
+  ldflags = [ "-s" "-w" "-X github.com/cube2222/octosql/cmd.VERSION=${version}" ];
+
+  postInstall = ''
+    rm -v $out/bin/tester
+  '';
+
+  meta = with lib; {
+    description = "Commandline tool for joining, analyzing and transforming data from multiple databases and file formats using SQL";
+    homepage = "https://github.com/cube2222/octosql";
+    license = licenses.mpl20;
+    maintainers = with maintainers; [ arikgrahl ];
+    mainProgram = "octosql";
+  };
+}
diff --git a/pkgs/by-name/pr/promql-cli/package.nix b/pkgs/by-name/pr/promql-cli/package.nix
new file mode 100644
index 000000000000..d5188e83f293
--- /dev/null
+++ b/pkgs/by-name/pr/promql-cli/package.nix
@@ -0,0 +1,32 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+  pname = "promql-cli";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "nalbury";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-EV63fdG+GF+kVLH2TxHPhRcUU5xBvkW5bhHC1lEoj84=";
+  };
+
+  vendorHash = "sha256-jhNll04xGaxS6NJTh4spSW9zPrff8jk5OEQiRevPQwU=";
+
+  ldflags = [ "-s" "-w" ];
+
+  postInstall = ''
+    mv -v $out/bin/promql-cli $out/bin/promql
+  '';
+
+  meta = with lib; {
+    description = "Command-line tool to query a Prometheus server with PromQL and visualize the output";
+    homepage = "https://github.com/nalbury/promql-cli";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ arikgrahl ];
+    mainProgram = "promql";
+  };
+}
diff --git a/pkgs/development/tools/konf/default.nix b/pkgs/development/tools/konf/default.nix
deleted file mode 100644
index dcba4474f0d3..000000000000
--- a/pkgs/development/tools/konf/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ lib
-, buildGoModule
-, fetchFromGitHub
-}:
-
-buildGoModule rec {
-  pname = "konf";
-  version = "0.7.0";
-
-  src = fetchFromGitHub {
-    owner = "SimonTheLeg";
-    repo = "konf-go";
-    rev = "v${version}";
-    hash = "sha256-GSrR2uLeGodmE1egRtvTyWhJckYUnI97n7dnmjPvu3k=";
-  };
-
-  vendorHash = "sha256-sB3j19HrTtaRqNcooqNy8vBvuzxxyGDa7MOtiGoVgN8=";
-
-  ldflags = [ "-s" "-w" ];
-
-  meta = with lib; {
-    description = "Lightweight and blazing fast kubeconfig manager which allows to use different kubeconfigs at the same time";
-    mainProgram = "konf-go";
-    homepage = "https://github.com/SimonTheLeg/konf-go";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ arikgrahl ];
-  };
-}
diff --git a/pkgs/tools/misc/grafterm/default.nix b/pkgs/tools/misc/grafterm/default.nix
deleted file mode 100644
index a15ab6e5ed0f..000000000000
--- a/pkgs/tools/misc/grafterm/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ lib
-, buildGoModule
-, fetchFromGitHub
-}:
-
-buildGoModule rec {
-  pname = "grafterm";
-  version = "0.2.0";
-
-  src = fetchFromGitHub {
-    owner = "slok";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-0pM36rAmwx/P1KAlmVaGoSj8eb9JucYycNC2R867dVo=";
-  };
-
-  vendorHash = "sha256-veg5B68AQhkSZg8YA/e4FbqJNG0YGwnUQFsAdscz0QI=";
-
-  ldflags = [ "-s" "-w" "-X main.Version=${version}" ];
-
-  meta = with lib; {
-    description = "Command-line tool for rendering metrics dashboards inspired by Grafana";
-    homepage = "https://github.com/slok/grafterm";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ arikgrahl ];
-    mainProgram = "grafterm";
-  };
-}
diff --git a/pkgs/tools/misc/octosql/default.nix b/pkgs/tools/misc/octosql/default.nix
deleted file mode 100644
index 675375cb0941..000000000000
--- a/pkgs/tools/misc/octosql/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ lib
-, buildGoModule
-, fetchFromGitHub
-}:
-
-buildGoModule rec {
-  pname = "octosql";
-  version = "0.13.0";
-
-  src = fetchFromGitHub {
-    owner  = "cube2222";
-    repo   = pname;
-    rev    = "v${version}";
-    sha256 = "sha256-kzbIts5d2KmFfaAnOdpIXI1fiqBYXe5t981g4Uyk/cc=";
-  };
-
-  vendorHash = "sha256-p/2UsvxxywQKtk/9wDa5fjS0z6xLLzDONuQ5AtnUonk=";
-
-  ldflags = [ "-s" "-w" "-X github.com/cube2222/octosql/cmd.VERSION=${version}" ];
-
-  postInstall = ''
-    rm -v $out/bin/tester
-  '';
-
-  meta = with lib; {
-    description = "Commandline tool for joining, analyzing and transforming data from multiple databases and file formats using SQL";
-    homepage = "https://github.com/cube2222/octosql";
-    license = licenses.mpl20;
-    maintainers = with maintainers; [ arikgrahl ];
-    mainProgram = "octosql";
-  };
-}
diff --git a/pkgs/tools/misc/promql-cli/default.nix b/pkgs/tools/misc/promql-cli/default.nix
deleted file mode 100644
index d5188e83f293..000000000000
--- a/pkgs/tools/misc/promql-cli/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ lib
-, buildGoModule
-, fetchFromGitHub
-}:
-
-buildGoModule rec {
-  pname = "promql-cli";
-  version = "0.3.0";
-
-  src = fetchFromGitHub {
-    owner = "nalbury";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-EV63fdG+GF+kVLH2TxHPhRcUU5xBvkW5bhHC1lEoj84=";
-  };
-
-  vendorHash = "sha256-jhNll04xGaxS6NJTh4spSW9zPrff8jk5OEQiRevPQwU=";
-
-  ldflags = [ "-s" "-w" ];
-
-  postInstall = ''
-    mv -v $out/bin/promql-cli $out/bin/promql
-  '';
-
-  meta = with lib; {
-    description = "Command-line tool to query a Prometheus server with PromQL and visualize the output";
-    homepage = "https://github.com/nalbury/promql-cli";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ arikgrahl ];
-    mainProgram = "promql";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index df3c7b428dac..78be565db511 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -787,8 +787,6 @@ with pkgs;
 
   octosuite = callPackage ../tools/security/octosuite { };
 
-  octosql = callPackage ../tools/misc/octosql { };
-
   onesixtyone = callPackage ../tools/security/onesixtyone { };
 
   oletools = with python3.pkgs; toPythonApplication oletools;
@@ -8495,8 +8493,6 @@ with pkgs;
 
   gql = callPackage ../applications/version-management/gql { };
 
-  grafterm = callPackage ../tools/misc/grafterm { };
-
   gradience = callPackage ../applications/misc/gradience { };
 
   grafx2 = callPackage ../applications/graphics/grafx2 { };
@@ -17051,8 +17047,6 @@ with pkgs;
 
   kona = callPackage ../development/interpreters/kona { };
 
-  konf = callPackage ../development/tools/konf { };
-
   lambda-lisp = callPackage ../development/interpreters/lambda-lisp { };
   lambda-lisp-blc = lambda-lisp;
 
@@ -26074,8 +26068,6 @@ with pkgs;
 
   liquibase_redshift_extension = callPackage ../development/java-modules/liquibase_redshift_extension { };
 
-  promql-cli = callPackage ../tools/misc/promql-cli { };
-
   prom2json = callPackage ../servers/monitoring/prometheus/prom2json.nix { };
   prometheus = callPackage ../servers/monitoring/prometheus { };
   prometheus-alertmanager = callPackage ../servers/monitoring/prometheus/alertmanager.nix { };
