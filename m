From: "Jeremy Fleischman" <jeremyfleischman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treefmt1: remove
Date: Thu, 06 Mar 2025 22:29:43 +0000
Message-ID: <387745.patch.063749f4a87f@nixpkgs.nixlore.dev>
In-Reply-To: <387745@nixpkgs.nixlore.dev>
References: <387745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387745/commits/063749f4a87f1672f64d68b472830219ea8cd964
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`treefmt2` is stable, and `treefmt1` hasn't been maintained for a while now.
Let's get rid of it!
---
 pkgs/by-name/ni/nixfmt-tree/package.nix |  4 +--
 pkgs/by-name/tr/treefmt/package.nix     | 40 +++++++++++++++++++++++++
 pkgs/by-name/tr/treefmt1/package.nix    | 27 -----------------
 pkgs/by-name/tr/treefmt2/package.nix    | 40 -------------------------
 pkgs/top-level/aliases.nix              |  3 +-
 5 files changed, 44 insertions(+), 70 deletions(-)
 create mode 100644 pkgs/by-name/tr/treefmt/package.nix
 delete mode 100644 pkgs/by-name/tr/treefmt1/package.nix
 delete mode 100644 pkgs/by-name/tr/treefmt2/package.nix

diff --git a/pkgs/by-name/ni/nixfmt-tree/package.nix b/pkgs/by-name/ni/nixfmt-tree/package.nix
index d16d79c67460..eaf6b2ab05d3 100644
--- a/pkgs/by-name/ni/nixfmt-tree/package.nix
+++ b/pkgs/by-name/ni/nixfmt-tree/package.nix
@@ -4,7 +4,7 @@
   buildEnv,
   makeWrapper,
   writers,
-  treefmt2,
+  treefmt,
   nixfmt-rfc-style,
   nixfmt-tree,
 
@@ -27,7 +27,7 @@ buildEnv {
   name = "nixfmt-tree";
 
   # Allows this derivation to be used as a shell providing both treefmt and nixfmt
-  paths = [ treefmt2 ] ++ runtimePackages;
+  paths = [ treefmt ] ++ runtimePackages;
   pathsToLink = [ "/bin" ];
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/tr/treefmt/package.nix b/pkgs/by-name/tr/treefmt/package.nix
new file mode 100644
index 000000000000..0aca91e20c5c
--- /dev/null
+++ b/pkgs/by-name/tr/treefmt/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule rec {
+  pname = "treefmt";
+  version = "2.1.1";
+
+  src = fetchFromGitHub {
+    owner = "numtide";
+    repo = "treefmt";
+    rev = "v${version}";
+    hash = "sha256-XD61nZhdXYrFzprv/YuazjXK/NWP5a9oCF6WBO2XTY0=";
+  };
+
+  vendorHash = "sha256-0qCOpLMuuiYNCX2Lqa/DUlkmDoPIyUzUHIsghoIaG1s=";
+
+  subPackages = [ "." ];
+
+  env.CGO_ENABLED = 1;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/numtide/treefmt/v2/build.Name=treefmt"
+    "-X github.com/numtide/treefmt/v2/build.Version=v${version}"
+  ];
+
+  meta = {
+    description = "one CLI to format the code tree";
+    homepage = "https://github.com/numtide/treefmt";
+    license = lib.licenses.mit;
+    maintainers = [
+      lib.maintainers.brianmcgee
+      lib.maintainers.zimbatm
+    ];
+    mainProgram = "treefmt";
+  };
+}
diff --git a/pkgs/by-name/tr/treefmt1/package.nix b/pkgs/by-name/tr/treefmt1/package.nix
deleted file mode 100644
index f600c6573991..000000000000
--- a/pkgs/by-name/tr/treefmt1/package.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-}:
-rustPlatform.buildRustPackage rec {
-  pname = "treefmt";
-  version = "0.6.1";
-
-  src = fetchFromGitHub {
-    owner = "numtide";
-    repo = "treefmt";
-    rev = "v${version}";
-    hash = "sha256-icAe54Mv1xpOjUPSk8QDZaMk2ueNvjER6UyJ9uyUL6s=";
-  };
-
-  useFetchCargoVendor = true;
-  cargoHash = "sha256-OLKqfAYHGgEkjU5lVkbuH2eVZIZ3cw9w9n4/MkqbX/8=";
-
-  meta = {
-    description = "one CLI to format the code tree";
-    homepage = "https://github.com/numtide/treefmt";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.zimbatm ];
-    mainProgram = "treefmt";
-  };
-}
diff --git a/pkgs/by-name/tr/treefmt2/package.nix b/pkgs/by-name/tr/treefmt2/package.nix
deleted file mode 100644
index 0aca91e20c5c..000000000000
--- a/pkgs/by-name/tr/treefmt2/package.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-buildGoModule rec {
-  pname = "treefmt";
-  version = "2.1.1";
-
-  src = fetchFromGitHub {
-    owner = "numtide";
-    repo = "treefmt";
-    rev = "v${version}";
-    hash = "sha256-XD61nZhdXYrFzprv/YuazjXK/NWP5a9oCF6WBO2XTY0=";
-  };
-
-  vendorHash = "sha256-0qCOpLMuuiYNCX2Lqa/DUlkmDoPIyUzUHIsghoIaG1s=";
-
-  subPackages = [ "." ];
-
-  env.CGO_ENABLED = 1;
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X github.com/numtide/treefmt/v2/build.Name=treefmt"
-    "-X github.com/numtide/treefmt/v2/build.Version=v${version}"
-  ];
-
-  meta = {
-    description = "one CLI to format the code tree";
-    homepage = "https://github.com/numtide/treefmt";
-    license = lib.licenses.mit;
-    maintainers = [
-      lib.maintainers.brianmcgee
-      lib.maintainers.zimbatm
-    ];
-    mainProgram = "treefmt";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 39160fd7420d..63af001a9a2f 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1493,7 +1493,8 @@ mapAliases {
   transmission = lib.warnOnInstantiate (transmission3Warning {}) transmission_3; # Added 2024-06-10
   transmission-gtk = lib.warnOnInstantiate (transmission3Warning {suffix = "-gtk";}) transmission_3-gtk; # Added 2024-06-10
   transmission-qt = lib.warnOnInstantiate (transmission3Warning {suffix = "-qt";}) transmission_3-qt; # Added 2024-06-10
-  treefmt = treefmt2; # 2024-06-28
+  treefmt1 = throw "treefmt1 has been removed as it is not maintained anymore. Consider using `treefmt` instead."; # 2025-03-06
+  treefmt2 = lib.warnOnInstantiate "treefmt2 has been renamed to treefmt" treefmt; # 2025-03-06
   libtransmission = lib.warnOnInstantiate (transmission3Warning {prefix = "lib";}) libtransmission_3; # Added 2024-06-10
   tracker = lib.warnOnInstantiate "tracker has been renamed to tinysparql" tinysparql; # Added 2024-09-30
   tracker-miners = lib.warnOnInstantiate "tracker-miners has been renamed to localsearch" localsearch; # Added 2024-09-30
