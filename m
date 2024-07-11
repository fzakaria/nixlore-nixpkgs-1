From: "Matias Zwinger" <matias.zwinger@csc.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mumps: init at 5.7.2.0
Date: Thu, 11 Jul 2024 07:52:23 +0000
Message-ID: <326257.patch.a132b03ba489@nixpkgs.nixlore.dev>
In-Reply-To: <326257@nixpkgs.nixlore.dev>
References: <326257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326257/commits/a132b03ba48977da68b07382aeb7661d002b8faa
X-GitHub-Login: mk3z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mumps/dont-download.diff | 25 +++++++++++
 pkgs/by-name/mu/mumps/package.nix        | 57 ++++++++++++++++++++++++
 2 files changed, 82 insertions(+)
 create mode 100644 pkgs/by-name/mu/mumps/dont-download.diff
 create mode 100644 pkgs/by-name/mu/mumps/package.nix

diff --git a/pkgs/by-name/mu/mumps/dont-download.diff b/pkgs/by-name/mu/mumps/dont-download.diff
new file mode 100644
index 000000000000..81cfb6c0ff54
--- /dev/null
+++ b/pkgs/by-name/mu/mumps/dont-download.diff
@@ -0,0 +1,25 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 20e4e2b..3804beb 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -109,19 +109,7 @@ message(STATUS "MUMPS LAPACK_VENDOR: ${LAPACK_VENDOR}")
+ message(STATUS "MUMPS SCALAPACK_VENDOR: ${SCALAPACK_VENDOR}")
+ 
+ # --- download MUMPS source
+-include(FetchContent)
+-
+-set(url "https://mumps-solver.org/MUMPS_${MUMPS_UPSTREAM_VERSION}.tar.gz")
+-
+-set(FETCHCONTENT_QUIET no)
+-
+-FetchContent_Populate(${PROJECT_NAME}
+-SOURCE_DIR ${PROJECT_SOURCE_DIR}/mumps/${MUMPS_UPSTREAM_VERSION}
+-URL ${url}
+-TLS_VERIFY ${CMAKE_TLS_VERIFY}
+-)
+-
+-message(VERBOSE "MUMPS ${MUMPS_UPSTREAM_VERSION} source directory: ${mumps_SOURCE_DIR}")
++set(mumps_SOURCE_DIR "${CMAKE_CURRENT_SOURCE_DIR}/mumps")
+ 
+ # --- MUMPS build
+ 
diff --git a/pkgs/by-name/mu/mumps/package.nix b/pkgs/by-name/mu/mumps/package.nix
new file mode 100644
index 000000000000..d176db198c3e
--- /dev/null
+++ b/pkgs/by-name/mu/mumps/package.nix
@@ -0,0 +1,57 @@
+{
+  stdenv,
+  lib,
+  fetchzip,
+  fetchFromGitHub,
+  cmake,
+  gfortran,
+  liblapack,
+  mpi,
+  scalapack,
+}:
+let
+  mumps-src = fetchzip {
+    url = "https://mumps-solver.org/MUMPS_5.7.2.tar.gz";
+    sha256 = "sha256-8El59ljlxryQF1HsbWzUxquRNuGg7QlKDZ47RyuX/R4=";
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  name = "mumps";
+  version = "5.7.2.0";
+
+  src = fetchFromGitHub {
+    owner = "scivision";
+    repo = "mumps";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-IoVByeXHjxx2a0+rvJqTFl4nngo8XLc1vp//LO4khqk=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    gfortran
+  ];
+
+  buildInputs = [
+    liblapack
+    mpi
+    scalapack
+  ];
+
+  patches = [ ./dont-download.diff ];
+
+  cmakeFlags = [ "-DBUILD_SHARED_LIBS=on" ];
+
+  preConfigure = ''
+    mkdir -p mumps
+    cp -r ${mumps-src}/* mumps
+    chmod -R u+w mumps
+  '';
+
+  meta = with lib; {
+    description = "Parallel sparse direct solver";
+    homepage = "http://mumps-solver.org/";
+    platforms = platforms.unix;
+    license = licenses.cecill-c;
+    maintainers = with maintainers; [ mkez ];
+  };
+})
