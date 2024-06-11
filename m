From: "Kiran Shila" <me@kiranshila.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add kiranshila
Date: Tue, 11 Jun 2024 23:41:34 +0000
Message-ID: <319163.patch.6bf3257e0ff8@nixpkgs.nixlore.dev>
In-Reply-To: <319163@nixpkgs.nixlore.dev>
References: <319163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319163/commits/6bf3257e0ff86ebd2ff233d27a8e62dad1415377
X-GitHub-Login: activexray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix    |  6 ++++
 pkgs/by-name/en/enzyme/package.nix | 47 ++++++++++++++++++++++++++++++
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/en/enzyme/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e4ce300f7cda..3816f6614f5c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11636,6 +11636,12 @@
     github = "kira-bruneau";
     githubId = 382041;
   };
+  kiranshila = {
+    email = "me@kiranshila.com";
+    name = "Kiran Shila";
+    github = "kiranshila";
+    githubId = 6305359;
+  };
   kirelagin = {
     email = "kirelagin@gmail.com";
     matrix = "@kirelagin:matrix.org";
diff --git a/pkgs/by-name/en/enzyme/package.nix b/pkgs/by-name/en/enzyme/package.nix
new file mode 100644
index 000000000000..27d536cd2640
--- /dev/null
+++ b/pkgs/by-name/en/enzyme/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  llvmPackages,
+  git,
+}:
+stdenv.mkDerivation rec {
+  pname = "enzyme";
+  version = "0.0.165";
+
+  src = fetchFromGitHub {
+    owner = "EnzymeAD";
+    repo = "Enzyme";
+    rev = "v${version}";
+    hash = "sha256-EyIpbcCJHj09Aa/NMr9BqOHvaWvaRqetCQRy2oxiJKE=";
+  };
+
+  postPatch = ''
+    patchShebangs enzyme
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    git
+  ];
+
+  buildInputs = with llvmPackages; [
+    llvm
+    libclang
+  ];
+
+  cmakeFlags = [
+    "-S../enzyme"
+    "-DLLVM_DIR=${llvmPackages.llvm.dev}"
+    "-DClang_DIR=${llvmPackages.libclang.dev}"
+  ];
+
+  meta = with lib; {
+    homepage = "https://enzyme.mit.edu/";
+    description = "High-performance automatic differentiation of LLVM and MLIR.";
+    maintainers = with maintainers; [ kiranshila ];
+    platforms = platforms.all;
+    license = licenses.asl20-llvm;
+  };
+}
