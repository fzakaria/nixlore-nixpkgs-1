From: "Sergei Zimmerman" <145775305+xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] bear: 3.1.3 -> 3.1.5
Date: Thu, 17 Oct 2024 11:52:48 +0000
Message-ID: <349267.patch.e758ca25b378@nixpkgs.nixlore.dev>
In-Reply-To: <349267@nixpkgs.nixlore.dev>
References: <349267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349267/commits/e758ca25b37816a463c06c57dcd07c26a86a25f3
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump to 3.1.5 and switch from protobuf_25 to protobuf, since upstream
3.1.4 has a patch that fixed previously encountered build failures.

Drop stale patch for functional tests that aren't run anyway.
Next patches reenable tests.
---
 .../tools/build-managers/bear/default.nix     | 13 +++-----
 .../bear/fix-functional-tests.patch           | 32 -------------------
 2 files changed, 4 insertions(+), 41 deletions(-)
 delete mode 100644 pkgs/development/tools/build-managers/bear/fix-functional-tests.patch

diff --git a/pkgs/development/tools/build-managers/bear/default.nix b/pkgs/development/tools/build-managers/bear/default.nix
index 489181187c4e..6595c143084f 100644
--- a/pkgs/development/tools/build-managers/bear/default.nix
+++ b/pkgs/development/tools/build-managers/bear/default.nix
@@ -6,7 +6,7 @@
   ninja,
   pkg-config,
   grpc,
-  protobuf_25,
+  protobuf,
   openssl,
   nlohmann_json,
   gtest,
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation rec {
   pname = "bear";
-  version = "3.1.3";
+  version = "3.1.5";
 
   src = fetchFromGitHub {
     owner = "rizsotto";
     repo = pname;
     rev = version;
-    hash = "sha256-1nZPzgLWcmaRkOUXdm16IW2Nw/p1w8GBGEfZX/v+En0=";
+    hash = "sha256-pwdjytP+kmTwozRl1Gd0jUqRs3wfvcYPqiQvVwa6s9c=";
   };
 
   nativeBuildInputs = [
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     grpc
-    protobuf_25
+    protobuf
     openssl
     nlohmann_json
     gtest
@@ -63,11 +63,6 @@ stdenv.mkDerivation rec {
     (lib.cmakeBool "ENABLE_FUNC_TESTS" false)
   ];
 
-  patches = [
-    # Fix toolchain environment variable handling and the Darwin SIP check.
-    ./fix-functional-tests.patch
-  ];
-
   postPatch = ''
     patchShebangs test/bin
 
diff --git a/pkgs/development/tools/build-managers/bear/fix-functional-tests.patch b/pkgs/development/tools/build-managers/bear/fix-functional-tests.patch
deleted file mode 100644
index 99d64f26d077..000000000000
--- a/pkgs/development/tools/build-managers/bear/fix-functional-tests.patch
+++ /dev/null
@@ -1,32 +0,0 @@
-diff --git a/test/lit.cfg b/test/lit.cfg
-index 118c979..b69fecc 100644
---- a/test/lit.cfg
-+++ b/test/lit.cfg
-@@ -207,13 +207,8 @@ def is_preload_disabled():
-     if is_windows:
-         return True
-     elif sys.platform == 'darwin':
--        command = ['csrutil', 'status']
--        pattern = re.compile(r'System Integrity Protection status:\s+enabled')
--        try:
--            output = subprocess.check_output(command, stderr=subprocess.STDOUT)
--            return any(pattern.match(line) for line in output.decode('utf-8').splitlines())
--        except (OSError, subprocess.CalledProcessError):
--            return False
-+        # csrutil(8) isn't available in the Nix build sandbox.
-+        return True
-     else:
-         return False
- 
-@@ -221,6 +216,11 @@ def is_preload_disabled():
- if not is_preload_disabled():
-     config.available_features.add('preload')
- 
-+# Preserve the variables required for the Nix toolchain wrappers.
-+for var, value in os.environ.items():
-+    if var.startswith('NIX_'):
-+        config.environment[var] = value
-+
- print(config.substitutions)
- print(config.environment)
- print(config.available_features)
