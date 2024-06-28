From: "GetPsyched" <priyanshu@getpsyched.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opensta: init at 2.2.0
Date: Fri, 28 Jun 2024 13:32:01 +0000
Message-ID: <323156.patch.6c1991b5b39f@nixpkgs.nixlore.dev>
In-Reply-To: <323156@nixpkgs.nixlore.dev>
References: <323156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323156/commits/6c1991b5b39f97ba58376fd0f6a66856a15012f8
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opensta/package.nix | 42 +++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/op/opensta/package.nix

diff --git a/pkgs/by-name/op/opensta/package.nix b/pkgs/by-name/op/opensta/package.nix
new file mode 100644
index 000000000000..18bbc643b594
--- /dev/null
+++ b/pkgs/by-name/op/opensta/package.nix
@@ -0,0 +1,42 @@
+{ lib
+, fetchFromGitHub
+, stdenv
+
+, # dependencies
+  cmake
+, flex
+, bison
+, swig
+, zlib
+, tcl
+}:
+
+let
+  version = "2.2.0";
+in
+stdenv.mkDerivation {
+  pname = "opensta";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "The-OpenROAD-Project";
+    repo = "OpenSTA";
+    rev = "v${version}";
+    hash = "sha256-qKcTEtFdZM/VKFbo6ldoXfJgHsS2JMf+9IfrPja5GLw=";
+  };
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'find_package(SWIG REQUIRED 3.0)' 'find_package(SWIG)'
+  '';
+
+  nativeBuildInputs = [ cmake flex bison swig ];
+  buildInputs = [ zlib tcl ];
+
+  meta = {
+    description = "A gate level static timing verifier";
+    homepage = "https://github.com/The-OpenROAD-Project/OpenSTA";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ ];
+  };
+}
