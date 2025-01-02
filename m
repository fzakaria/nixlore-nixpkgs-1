From: "Ashley Ruglys" <ashley.ruglys@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shader-slang: init at v2025.1
Date: Thu, 02 Jan 2025 07:40:05 +0000
Message-ID: <370147.patch.34478a3dbe85@nixpkgs.nixlore.dev>
In-Reply-To: <370147@nixpkgs.nixlore.dev>
References: <370147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370147/commits/34478a3dbe856bae443e47b44985c58c16ba9f3a
X-GitHub-Login: expenses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix          |  6 +++++
 pkgs/by-name/sh/shader-slang/package.nix | 34 ++++++++++++++++++++++++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/sh/shader-slang/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a3cc89d57ed7..a8a34b0af46e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7217,6 +7217,12 @@
     githubId = 873530;
     name = "Alexey Levan";
   };
+  expenses = {
+    email = "ashley.ruglys@gmail.com";
+    github = "expenses";
+    githubId = 13566135;
+    name = "Ashley Ruglys";
+  };
   exploitoverload = {
     email = "nix@exploitoverload.com";
     github = "exploitoverload";
diff --git a/pkgs/by-name/sh/shader-slang/package.nix b/pkgs/by-name/sh/shader-slang/package.nix
new file mode 100644
index 000000000000..108decebdc90
--- /dev/null
+++ b/pkgs/by-name/sh/shader-slang/package.nix
@@ -0,0 +1,34 @@
+{ lib, stdenv, fetchFromGitHub, cmake, python3, llvmPackages_13, xorg, }:
+stdenv.mkDerivation (finalAttrs: {
+  name = "shader-slang";
+  version = "v2025.1";
+  nativeBuildInputs = [ cmake python3 ];
+  buildInputs =
+    [ llvmPackages_13.libllvm llvmPackages_13.clang-unwrapped xorg.libX11 ];
+  src = fetchFromGitHub {
+    owner = "shader-slang";
+    repo = "slang";
+    rev = finalAttrs.version;
+    hash = "sha256-uTf2GOEaqcZ8ZKGBFit5UU1JycMLYpKSq0Zvxxct+JI=";
+    fetchSubmodules = true;
+  };
+  cmakeFlags = [ "-DSLANG_SLANG_LLVM_FLAVOR=USE_SYSTEM_LLVM" ];
+  meta = with lib; {
+    description = "The Slang Shading Language and Compiler";
+    longDescription = ''
+      The Slang shading language and compiler is a proven open-source technology
+      empowering real-time graphics developers with flexible, innovative
+      features that complement existing shading languages, including neural
+      computation inside graphics shaders. Slang’s support for modular code
+      significantly simplifies the development and maintenance of large
+      codebases, while its compiler enables smooth migration paths for existing
+      HLSL and GLSL shaders. The Slang compiler also supports multiple backend
+      targets for portable code deployment across diverse APIs and platforms.
+    '';
+    homepage = "https://shader-slang.com/";
+    license = licenses.asl20-llvm;
+    mainProgram = "slangc";
+    platforms = platforms.all;
+    maintainers = with maintainers; [ expenses ];
+  };
+})
