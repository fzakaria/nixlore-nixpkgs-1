From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] osrm-backend: move to pkgs/by-name
Date: Mon, 21 Apr 2025 11:23:49 +0000
Message-ID: <400514.patch.e2316a0b8810@nixpkgs.nixlore.dev>
In-Reply-To: <400514@nixpkgs.nixlore.dev>
References: <400514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400514/commits/e2316a0b88108c75a8749be6b72095f64b096913
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../os/osrm-backend/boost187-compat.patch     | 14 ++++
 pkgs/by-name/os/osrm-backend/package.nix      | 73 +++++++++++++++++++
 .../osrm-backend/boost187-compat.patch        | 14 ----
 pkgs/servers/osrm-backend/default.nix         | 70 ------------------
 pkgs/top-level/all-packages.nix               |  3 -
 5 files changed, 87 insertions(+), 87 deletions(-)
 create mode 100644 pkgs/by-name/os/osrm-backend/boost187-compat.patch
 create mode 100644 pkgs/by-name/os/osrm-backend/package.nix
 delete mode 100644 pkgs/servers/osrm-backend/boost187-compat.patch
 delete mode 100644 pkgs/servers/osrm-backend/default.nix

diff --git a/pkgs/by-name/os/osrm-backend/boost187-compat.patch b/pkgs/by-name/os/osrm-backend/boost187-compat.patch
new file mode 100644
index 000000000000..4c5aa5eb05a8
--- /dev/null
+++ b/pkgs/by-name/os/osrm-backend/boost187-compat.patch
@@ -0,0 +1,14 @@
+diff --git a/include/server/server.hpp b/include/server/server.hpp
+index 34b8982e67a..02b0dda050d 100644
+--- a/include/server/server.hpp
++++ b/include/server/server.hpp
+@@ -53,8 +53,7 @@ class Server
+         const auto port_string = std::to_string(port);
+ 
+         boost::asio::ip::tcp::resolver resolver(io_context);
+-        boost::asio::ip::tcp::resolver::query query(address, port_string);
+-        boost::asio::ip::tcp::endpoint endpoint = *resolver.resolve(query);
++        boost::asio::ip::tcp::endpoint endpoint = *resolver.resolve(address, port_string).begin();
+ 
+         acceptor.open(endpoint.protocol());
+ #ifdef SO_REUSEPORT
diff --git a/pkgs/by-name/os/osrm-backend/package.nix b/pkgs/by-name/os/osrm-backend/package.nix
new file mode 100644
index 000000000000..cc27fa5b2f73
--- /dev/null
+++ b/pkgs/by-name/os/osrm-backend/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  bzip2,
+  libxml2,
+  libzip,
+  boost,
+  lua,
+  luabind,
+  tbb_2021_11,
+  expat,
+  nixosTests,
+}:
+
+let
+  tbb = tbb_2021_11;
+in
+stdenv.mkDerivation {
+  pname = "osrm-backend";
+  version = "5.27.1-unstable-2024-11-03";
+
+  src = fetchFromGitHub {
+    owner = "Project-OSRM";
+    repo = "osrm-backend";
+    rev = "3614af7f6429ee35c3f2e836513b784a74664ab6";
+    hash = "sha256-iix++G49cC13wZGZIpXu1SWGtVAcqpuX3GhsIaETzUU=";
+  };
+
+  patches = [
+    # Taken from https://github.com/Project-OSRM/osrm-backend/pull/7073.
+    ./boost187-compat.patch
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    bzip2
+    libxml2
+    libzip
+    boost
+    lua
+    luabind
+    tbb
+    expat
+  ];
+
+  # Needed with GCC 12
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=uninitialized";
+
+  postInstall = ''
+    mkdir -p $out/share/osrm-backend
+    cp -r ../profiles $out/share/osrm-backend/profiles
+  '';
+
+  passthru.tests = {
+    inherit (nixosTests) osrm-backend;
+  };
+
+  meta = {
+    homepage = "https://github.com/Project-OSRM/osrm-backend/wiki";
+    description = "Open Source Routing Machine computes shortest paths in a graph. It was designed to run well with map data from the Openstreetmap Project";
+    changelog = "https://github.com/Project-OSRM/osrm-backend/blob/master/CHANGELOG.md";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ erictapen ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/servers/osrm-backend/boost187-compat.patch b/pkgs/servers/osrm-backend/boost187-compat.patch
deleted file mode 100644
index 4c5aa5eb05a8..000000000000
--- a/pkgs/servers/osrm-backend/boost187-compat.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/include/server/server.hpp b/include/server/server.hpp
-index 34b8982e67a..02b0dda050d 100644
---- a/include/server/server.hpp
-+++ b/include/server/server.hpp
-@@ -53,8 +53,7 @@ class Server
-         const auto port_string = std::to_string(port);
- 
-         boost::asio::ip::tcp::resolver resolver(io_context);
--        boost::asio::ip::tcp::resolver::query query(address, port_string);
--        boost::asio::ip::tcp::endpoint endpoint = *resolver.resolve(query);
-+        boost::asio::ip::tcp::endpoint endpoint = *resolver.resolve(address, port_string).begin();
- 
-         acceptor.open(endpoint.protocol());
- #ifdef SO_REUSEPORT
diff --git a/pkgs/servers/osrm-backend/default.nix b/pkgs/servers/osrm-backend/default.nix
deleted file mode 100644
index ed811594bfc2..000000000000
--- a/pkgs/servers/osrm-backend/default.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  bzip2,
-  libxml2,
-  libzip,
-  boost,
-  lua,
-  luabind,
-  tbb,
-  expat,
-  nixosTests,
-}:
-
-stdenv.mkDerivation {
-  pname = "osrm-backend";
-  version = "5.27.1-unstable-2024-11-03";
-
-  src = fetchFromGitHub {
-    owner = "Project-OSRM";
-    repo = "osrm-backend";
-    rev = "3614af7f6429ee35c3f2e836513b784a74664ab6";
-    hash = "sha256-iix++G49cC13wZGZIpXu1SWGtVAcqpuX3GhsIaETzUU=";
-  };
-
-  patches = [
-    # Taken from https://github.com/Project-OSRM/osrm-backend/pull/7073.
-    ./boost187-compat.patch
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-
-  buildInputs = [
-    bzip2
-    libxml2
-    libzip
-    boost
-    lua
-    luabind
-    tbb
-    expat
-  ];
-
-  # Needed with GCC 12
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=uninitialized";
-
-  postInstall = ''
-    mkdir -p $out/share/osrm-backend
-    cp -r ../profiles $out/share/osrm-backend/profiles
-  '';
-
-  passthru.tests = {
-    inherit (nixosTests) osrm-backend;
-  };
-
-  meta = {
-    homepage = "https://github.com/Project-OSRM/osrm-backend/wiki";
-    description = "Open Source Routing Machine computes shortest paths in a graph. It was designed to run well with map data from the Openstreetmap Project";
-    changelog = "https://github.com/Project-OSRM/osrm-backend/blob/master/CHANGELOG.md";
-    license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ erictapen ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 44c912ee8e48..ccde4159befe 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12205,9 +12205,6 @@ with pkgs;
   opensmtpd = callPackage ../servers/mail/opensmtpd { };
   opensmtpd-extras = callPackage ../servers/mail/opensmtpd/extras.nix { };
   opensmtpd-filter-rspamd = callPackage ../servers/mail/opensmtpd/filter-rspamd.nix { };
-  osrm-backend = callPackage ../servers/osrm-backend {
-    tbb = tbb_2021_11;
-  };
 
   system-sendmail = lowPrio (callPackage ../servers/mail/system-sendmail { });
 
