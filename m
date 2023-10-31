From: "Tad Fisher" <tadfisher@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fruit: init at 3.7.1
Date: Tue, 31 Oct 2023 18:36:06 +0000
Message-ID: <264642.patch.fe0686de1b4b@nixpkgs.nixlore.dev>
In-Reply-To: <264642@nixpkgs.nixlore.dev>
References: <264642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264642/commits/fe0686de1b4b947fa3aed2af1fe91d78d36d5471
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/fruit/package.nix | 50 +++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/fr/fruit/package.nix

diff --git a/pkgs/by-name/fr/fruit/package.nix b/pkgs/by-name/fr/fruit/package.nix
new file mode 100644
index 000000000000..63bc0317d91b
--- /dev/null
+++ b/pkgs/by-name/fr/fruit/package.nix
@@ -0,0 +1,50 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, cmake
+, withBoost ? true, boost ? null
+}:
+
+assert withBoost -> boost != null;
+
+let
+  version = "3.7.1";
+
+in
+stdenv.mkDerivation {
+  pname = "fruit";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "google";
+    repo = "fruit";
+    rev = "v${version}";
+    hash = "sha256-G1xlSKVUOYPEpbd/F7kTPPUUjnnb9TRYeQZyJjpbPIQ=";
+  };
+
+  nativeBuildInputs =
+    [ cmake ]
+    ++ lib.optional withBoost boost;
+
+  cmakeFlags = [ (lib.cmakeBool "FRUIT_USES_BOOST" withBoost) ];
+  enableParallelBuilding = true;
+  enableParallelInstalling = true;
+
+  meta = {
+    homepage = "https://github.com/google/fruit";
+    description = "Fruit, a dependency injection framework for C++";
+    longDescription = ''
+      Fruit is a dependency injection framework for C++, loosely inspired by the
+      Guice framework for Java. It uses C++ metaprogramming together with some
+      C++11 features to detect most injection problems at compile-time. It
+      allows to split the implementation code in "components" (aka modules) that
+      can be assembled to form other components. From a component with no
+      requirements it's then possible to create an injector, that provides an
+      instance of the interfaces exposed by the component.
+    '';
+    changelog = "https://github.com/google/fruit/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ tadfisher ];
+    platforms = lib.platforms.all;
+  };
+}
