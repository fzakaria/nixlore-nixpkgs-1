From: "Jeremy Kolb" <kjeremy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] setuptools-rust-hook: Use correct python for cross
Date: Thu, 19 Oct 2023 18:30:47 +0000
Message-ID: <262123.patch.bf46f5e1a03a@nixpkgs.nixlore.dev>
In-Reply-To: <262123@nixpkgs.nixlore.dev>
References: <262123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262123/commits/bf46f5e1a03a277348f83e3c5c004468203078ed
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/hooks/default.nix        | 2 ++
 .../interpreters/python/hooks/setuptools-rust-hook.sh         | 4 +++-
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
index f7cc10274ae3..2a30d63fc98e 100644
--- a/pkgs/development/interpreters/python/hooks/default.nix
+++ b/pkgs/development/interpreters/python/hooks/default.nix
@@ -188,7 +188,9 @@ in {
         name = "setuptools-rust-setup-hook";
         propagatedBuildInputs = [ setuptools-rust ];
         substitutions = {
+          pyIncludeDir = "${python}/include/${python.libPrefix}";
           pyLibDir = "${python}/lib/${python.libPrefix}";
+          pyBin = python.interpreter;
           cargoBuildTarget = stdenv.hostPlatform.rust.rustcTargetSpec;
           cargoLinkerVar = stdenv.hostPlatform.rust.cargoEnvVarTarget;
           targetLinker = "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc";
diff --git a/pkgs/development/interpreters/python/hooks/setuptools-rust-hook.sh b/pkgs/development/interpreters/python/hooks/setuptools-rust-hook.sh
index 917c19ef9b31..c2cda07d9bd1 100644
--- a/pkgs/development/interpreters/python/hooks/setuptools-rust-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/setuptools-rust-hook.sh
@@ -7,7 +7,9 @@ setuptoolsRustSetup() {
         exit 1
     fi
 
-    export PYO3_CROSS_LIB_DIR="@pyLibDir@"
+    export PYO3_CROSS_INCLUDE_DIR="@pyIncludeDir@";
+    export PYO3_CROSS_LIB_DIR="@pyLibDir@";
+    export PYO3_PYTHON="@pyBin@";
     export CARGO_BUILD_TARGET=@cargoBuildTarget@
     # TODO theoretically setting linker should not be required because it is
     # already set in pkgs/build-support/rust/hooks/default.nix but build fails
