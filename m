From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/35] beanstalkd: move to by-name
Date: Thu, 25 Jul 2024 20:40:12 +0000
Message-ID: <329997.patch.e7d212886b54@nixpkgs.nixlore.dev>
In-Reply-To: <329997@nixpkgs.nixlore.dev>
References: <329997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329997/commits/e7d212886b54420a5ea94ce2be88071124838c38
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beanstalkd/package.nix | 36 ++++++++++++++++++++++++++
 pkgs/servers/beanstalkd/default.nix    | 36 --------------------------
 pkgs/top-level/all-packages.nix        |  2 --
 3 files changed, 36 insertions(+), 38 deletions(-)
 create mode 100644 pkgs/by-name/be/beanstalkd/package.nix
 delete mode 100644 pkgs/servers/beanstalkd/default.nix

diff --git a/pkgs/by-name/be/beanstalkd/package.nix b/pkgs/by-name/be/beanstalkd/package.nix
new file mode 100644
index 000000000000..42a0f01d0168
--- /dev/null
+++ b/pkgs/by-name/be/beanstalkd/package.nix
@@ -0,0 +1,36 @@
+{ lib, stdenv, fetchFromGitHub, installShellFiles, nixosTests }:
+
+stdenv.mkDerivation rec {
+  version = "1.13";
+  pname = "beanstalkd";
+
+  src = fetchFromGitHub {
+    owner = "kr";
+    repo = "beanstalkd";
+    rev = "v${version}";
+    hash = "sha256-xoudhPad4diGGE8iZaY1/4LiENlKT2dYcIR6wlQdlTU=";
+  };
+
+  hardeningDisable = [ "fortify" ];
+
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    installManPage doc/beanstalkd.1
+  '';
+
+  passthru.tests = {
+    smoke-test = nixosTests.beanstalkd;
+  };
+
+  meta = with lib; {
+    homepage = "http://kr.github.io/beanstalkd/";
+    description = "Simple, fast work queue";
+    license = licenses.mit;
+    maintainers = [ maintainers.zimbatm ];
+    platforms = platforms.all;
+    mainProgram = "beanstalkd";
+  };
+}
diff --git a/pkgs/servers/beanstalkd/default.nix b/pkgs/servers/beanstalkd/default.nix
deleted file mode 100644
index 42a0f01d0168..000000000000
--- a/pkgs/servers/beanstalkd/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, installShellFiles, nixosTests }:
-
-stdenv.mkDerivation rec {
-  version = "1.13";
-  pname = "beanstalkd";
-
-  src = fetchFromGitHub {
-    owner = "kr";
-    repo = "beanstalkd";
-    rev = "v${version}";
-    hash = "sha256-xoudhPad4diGGE8iZaY1/4LiENlKT2dYcIR6wlQdlTU=";
-  };
-
-  hardeningDisable = [ "fortify" ];
-
-  makeFlags = [ "PREFIX=${placeholder "out"}" ];
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  postInstall = ''
-    installManPage doc/beanstalkd.1
-  '';
-
-  passthru.tests = {
-    smoke-test = nixosTests.beanstalkd;
-  };
-
-  meta = with lib; {
-    homepage = "http://kr.github.io/beanstalkd/";
-    description = "Simple, fast work queue";
-    license = licenses.mit;
-    maintainers = [ maintainers.zimbatm ];
-    platforms = platforms.all;
-    mainProgram = "beanstalkd";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ebbb9b62760d..ed2192dd8e0f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6337,8 +6337,6 @@ with pkgs;
     usePoppler = true;
   };
 
-  beanstalkd = callPackage ../servers/beanstalkd { };
-
   beetsPackages = lib.recurseIntoAttrs (callPackage ../tools/audio/beets { });
   inherit (beetsPackages) beets beets-unstable;
 
