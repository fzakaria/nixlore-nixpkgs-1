From: "Donovan Glover" <donovan@dglover.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mint: migrate to by-name
Date: Thu, 13 Feb 2025 11:43:03 +0000
Message-ID: <381728.patch.5f60939acaa1@nixpkgs.nixlore.dev>
In-Reply-To: <381728@nixpkgs.nixlore.dev>
References: <381728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381728/commits/5f60939acaa113ca4a57809db163e2b9f6822681
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mint/package.nix            | 45 +++++++++++++++++++++
 pkgs/by-name/mi/mint/shards.nix             | 32 +++++++++++++++
 pkgs/development/compilers/mint/default.nix | 45 ---------------------
 pkgs/development/compilers/mint/shards.nix  | 32 ---------------
 pkgs/top-level/all-packages.nix             |  2 -
 5 files changed, 77 insertions(+), 79 deletions(-)
 create mode 100644 pkgs/by-name/mi/mint/package.nix
 create mode 100644 pkgs/by-name/mi/mint/shards.nix
 delete mode 100644 pkgs/development/compilers/mint/default.nix
 delete mode 100644 pkgs/development/compilers/mint/shards.nix

diff --git a/pkgs/by-name/mi/mint/package.nix b/pkgs/by-name/mi/mint/package.nix
new file mode 100644
index 000000000000..68f827aa562c
--- /dev/null
+++ b/pkgs/by-name/mi/mint/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  fetchFromGitHub,
+  crystal,
+  libxml2,
+  openssl,
+}:
+
+crystal.buildCrystalPackage rec {
+  pname = "mint";
+  version = "0.22.0";
+
+  src = fetchFromGitHub {
+    owner = "mint-lang";
+    repo = "mint";
+    rev = version;
+    hash = "sha256-82Oi9UJ530rZNGa6XxC1hNvRfZQx3fTZxhfSQeZmz54=";
+  };
+
+  format = "shards";
+
+  # Update with
+  #   nix-shell -p crystal2nix --run crystal2nix
+  # with mint's shard.lock file in the current directory
+  shardsFile = ./shards.nix;
+
+  nativeBuildInputs = [
+    libxml2 # xmllint
+  ];
+
+  buildInputs = [ openssl ];
+
+  preCheck = ''
+    substituteInPlace spec/spec_helper.cr \
+      --replace-fail "clear_env: true" "clear_env: false"
+  '';
+
+  meta = {
+    description = "Refreshing language for the front-end web";
+    mainProgram = "mint";
+    homepage = "https://www.mint-lang.com/";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ manveru ];
+  };
+}
diff --git a/pkgs/by-name/mi/mint/shards.nix b/pkgs/by-name/mi/mint/shards.nix
new file mode 100644
index 000000000000..2579fbe3b23f
--- /dev/null
+++ b/pkgs/by-name/mi/mint/shards.nix
@@ -0,0 +1,32 @@
+{
+  admiral = {
+    url = "https://github.com/jwaldrip/admiral.cr.git";
+    rev = "v1.12.1";
+    sha256 = "0x8v9i8ixs7xcwz35kdlqvz0pfm1cqzm6gvwdjfrps0drisk7f6i";
+  };
+  ameba = {
+    url = "https://github.com/crystal-ameba/ameba.git";
+    rev = "v1.6.4";
+    sha256 = "1kzr4ynd4r5w87y2czzrlir1dvqmv43ijm07804kgsy1g20k00fs";
+  };
+  ansi-escapes = {
+    url = "https://github.com/gtramontina/ansi-escapes.cr.git";
+    rev = "v1.0.0";
+    sha256 = "106cy7bq0j438cfs0zqcxhj84msjj9dybxlcjr8qhs1fpm02s00b";
+  };
+  baked_file_system = {
+    url = "https://github.com/schovi/baked_file_system.git";
+    rev = "v0.10.0";
+    sha256 = "10f25sby8ipps5c2jj4j2q30kscgv4g1s5nhdddmldhg9isj0jli";
+  };
+  dotenv = {
+    url = "https://github.com/gdotdesign/cr-dotenv.git";
+    rev = "v1.0.0";
+    sha256 = "00pdawysns1w1iqwh6j3shilpwh41ljz1chsqkacn6dj2yn21n0r";
+  };
+  markd = {
+    url = "https://github.com/icyleaf/markd.git";
+    rev = "v0.5.0";
+    sha256 = "1a677z57kwjq6lp4ws7br1ga8jgpgi8990glhd1r8756bdyd8mg0";
+  };
+}
diff --git a/pkgs/development/compilers/mint/default.nix b/pkgs/development/compilers/mint/default.nix
deleted file mode 100644
index 68f827aa562c..000000000000
--- a/pkgs/development/compilers/mint/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  crystal,
-  libxml2,
-  openssl,
-}:
-
-crystal.buildCrystalPackage rec {
-  pname = "mint";
-  version = "0.22.0";
-
-  src = fetchFromGitHub {
-    owner = "mint-lang";
-    repo = "mint";
-    rev = version;
-    hash = "sha256-82Oi9UJ530rZNGa6XxC1hNvRfZQx3fTZxhfSQeZmz54=";
-  };
-
-  format = "shards";
-
-  # Update with
-  #   nix-shell -p crystal2nix --run crystal2nix
-  # with mint's shard.lock file in the current directory
-  shardsFile = ./shards.nix;
-
-  nativeBuildInputs = [
-    libxml2 # xmllint
-  ];
-
-  buildInputs = [ openssl ];
-
-  preCheck = ''
-    substituteInPlace spec/spec_helper.cr \
-      --replace-fail "clear_env: true" "clear_env: false"
-  '';
-
-  meta = {
-    description = "Refreshing language for the front-end web";
-    mainProgram = "mint";
-    homepage = "https://www.mint-lang.com/";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ manveru ];
-  };
-}
diff --git a/pkgs/development/compilers/mint/shards.nix b/pkgs/development/compilers/mint/shards.nix
deleted file mode 100644
index 2579fbe3b23f..000000000000
--- a/pkgs/development/compilers/mint/shards.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  admiral = {
-    url = "https://github.com/jwaldrip/admiral.cr.git";
-    rev = "v1.12.1";
-    sha256 = "0x8v9i8ixs7xcwz35kdlqvz0pfm1cqzm6gvwdjfrps0drisk7f6i";
-  };
-  ameba = {
-    url = "https://github.com/crystal-ameba/ameba.git";
-    rev = "v1.6.4";
-    sha256 = "1kzr4ynd4r5w87y2czzrlir1dvqmv43ijm07804kgsy1g20k00fs";
-  };
-  ansi-escapes = {
-    url = "https://github.com/gtramontina/ansi-escapes.cr.git";
-    rev = "v1.0.0";
-    sha256 = "106cy7bq0j438cfs0zqcxhj84msjj9dybxlcjr8qhs1fpm02s00b";
-  };
-  baked_file_system = {
-    url = "https://github.com/schovi/baked_file_system.git";
-    rev = "v0.10.0";
-    sha256 = "10f25sby8ipps5c2jj4j2q30kscgv4g1s5nhdddmldhg9isj0jli";
-  };
-  dotenv = {
-    url = "https://github.com/gdotdesign/cr-dotenv.git";
-    rev = "v1.0.0";
-    sha256 = "00pdawysns1w1iqwh6j3shilpwh41ljz1chsqkacn6dj2yn21n0r";
-  };
-  markd = {
-    url = "https://github.com/icyleaf/markd.git";
-    rev = "v0.5.0";
-    sha256 = "1a677z57kwjq6lp4ws7br1ga8jgpgi8990glhd1r8756bdyd8mg0";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3ff3f49afac0..4807cd4604f7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6463,8 +6463,6 @@ with pkgs;
     jdk_headless = openjdk8_headless; # TODO: remove override https://github.com/NixOS/nixpkgs/pull/89731
   };
 
-  mint = callPackage ../development/compilers/mint { };
-
   mitscheme = callPackage ../development/compilers/mit-scheme {
     texinfo = texinfo6;
   };
