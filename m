From: "rucadi" <ruben.cano96@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] construct: init at master
Date: Thu, 15 Feb 2024 18:10:33 +0000
Message-ID: <289110.patch.2980a6a6a189@nixpkgs.nixlore.dev>
In-Reply-To: <289110@nixpkgs.nixlore.dev>
References: <289110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289110/commits/2980a6a6a189d8b9b5b5bfec396218d957940c98
X-GitHub-Login: Rucadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 +++
 .../compilers/construct/default.nix           | 37 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/compilers/construct/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 0c64b9fcce39..7381bc6e94e9 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15467,6 +15467,12 @@
     githubId = 61306;
     name = "Rene Treffer";
   };
+  rucadi = {
+    github = "ruben.canodiaz@gmail.com";
+    github = "rucadi";
+    githubId = 6445619;
+    name = "Ruben Cano Diaz";
+  };
   ruby0b = {
     github = "ruby0b";
     githubId = 106119328;
diff --git a/pkgs/development/compilers/construct/default.nix b/pkgs/development/compilers/construct/default.nix
new file mode 100644
index 000000000000..fb6d8fbc8ef3
--- /dev/null
+++ b/pkgs/development/compilers/construct/default.nix
@@ -0,0 +1,37 @@
+{ llvmPackages
+, stdenv
+, lib
+, fetchFromGitHub
+, boost
+}:
+
+stdenv.mkDerivation rec {
+  pname = "construct";
+  version = "master";
+
+  src = fetchFromGitHub {
+    owner = "Thomas-de-Bock";
+    repo = pname;
+    rev = "b109a7f67253364af2c405506a461935c6c887b6";
+    sha256 = "sha256-pOoqjtFkvMtof+YjV47JPu5tw/U6CU/MpL+C1Z1pgrE=";
+  };
+
+  buildInputs = [ boost ];
+
+  buildPhase = ''
+    make main
+  '';
+
+  installPhase = ''
+    mkdir -p $out/
+    cp -r bin $out/
+  '';
+
+  meta = with lib; {
+    description = "Construct is an abstraction over x86 NASM Assembly";
+    longDescription = "Construct adds features such as while loops, if statements, scoped macros and  function-call syntax to NASM Assembly.";
+    homepage = "https://github.com/Thomas-de-Bock/construct";
+    maintainers = with maintainers; [ rucadi ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ec5d9656791c..8616be5b425b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -502,6 +502,8 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) AppKit;
   };
 
+  construct = callPackage ../development/compilers/construct { };
+
   cmark = callPackage ../development/libraries/cmark { };
 
   cmark-gfm = callPackage ../development/libraries/cmark-gfm { };
