From: "jacekpoz" <jacekpoz@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libbitcoin-{blockchain,consensus,database,node,server}: init at 3.8.0
Date: Sun, 03 Nov 2024 23:23:20 +0000
Message-ID: <353535.patch.8a65e38a47bd@nixpkgs.nixlore.dev>
In-Reply-To: <353535@nixpkgs.nixlore.dev>
References: <353535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353535/commits/8a65e38a47bd6a1c35ab216818fca33a8abfc094
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../li/libbitcoin-blockchain/package.nix      | 54 +++++++++++++++++++
 .../li/libbitcoin-consensus/package.nix       | 44 +++++++++++++++
 .../li/libbitcoin-database/package.nix        | 44 +++++++++++++++
 pkgs/by-name/li/libbitcoin-node/package.nix   | 50 +++++++++++++++++
 pkgs/by-name/li/libbitcoin-server/package.nix | 50 +++++++++++++++++
 pkgs/top-level/all-packages.nix               | 25 +++++++--
 6 files changed, 262 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/li/libbitcoin-blockchain/package.nix
 create mode 100644 pkgs/by-name/li/libbitcoin-consensus/package.nix
 create mode 100644 pkgs/by-name/li/libbitcoin-database/package.nix
 create mode 100644 pkgs/by-name/li/libbitcoin-node/package.nix
 create mode 100644 pkgs/by-name/li/libbitcoin-server/package.nix

diff --git a/pkgs/by-name/li/libbitcoin-blockchain/package.nix b/pkgs/by-name/li/libbitcoin-blockchain/package.nix
new file mode 100644
index 000000000000..9484cc233fdf
--- /dev/null
+++ b/pkgs/by-name/li/libbitcoin-blockchain/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  autoreconfHook,
+  boost,
+  libbitcoin,
+  libbitcoin-consensus,
+  libbitcoin-database,
+  withConsensus ? true,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libbitcoin-blockchain";
+  version = "3.8.0";
+
+  src = fetchFromGitHub {
+    owner = "libbitcoin";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-wLIqigDYTqP1yYbpPKWWaNW5JV1O1h4PFMsbu3MRTB0=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+  propagatedBuildInputs = [
+    libbitcoin
+    libbitcoin-database
+  ] ++ (lib.optionals withConsensus [ libbitcoin-consensus ]);
+
+  enableParallelBuilding = true;
+
+  configureFlags =
+    [
+      "--with-tests=no"
+      "--with-boost=${boost.dev}"
+      "--with-boost-libdir=${boost.out}/lib"
+    ]
+    ++ (lib.optionals (!withConsensus) [
+      "--with-consensus=no"
+    ]);
+
+  meta = with lib; {
+    description = "Bitcoin blockchain library";
+    homepage = "https://libbitcoin.info/";
+    platforms = platforms.linux ++ platforms.darwin;
+    maintainers = with maintainers; [ jacekpoz ];
+    # AGPL with a lesser clause
+    license = licenses.agpl3Plus;
+  };
+}
diff --git a/pkgs/by-name/li/libbitcoin-consensus/package.nix b/pkgs/by-name/li/libbitcoin-consensus/package.nix
new file mode 100644
index 000000000000..04770c3b9f0a
--- /dev/null
+++ b/pkgs/by-name/li/libbitcoin-consensus/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  autoreconfHook,
+  boost,
+  libbitcoin,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libbitcoin-consensus";
+  version = "3.8.0";
+
+  src = fetchFromGitHub {
+    owner = "libbitcoin";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-MVzWMtgadOTEGksUym9jb2WVI6Hkj28IT3Twdp1N2ag=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+  propagatedBuildInputs = [ libbitcoin ];
+
+  enableParallelBuilding = true;
+
+  configureFlags = [
+    "--with-tests=no"
+    "--with-boost=${boost.dev}"
+    "--with-boost-libdir=${boost.out}/lib"
+  ];
+
+  meta = with lib; {
+    description = "Bitcoin consensus library";
+    homepage = "https://libbitcoin.info/";
+    platforms = platforms.linux ++ platforms.darwin;
+    maintainers = with maintainers; [ jacekpoz ];
+    # AGPL with a lesser clause
+    license = licenses.agpl3Plus;
+  };
+}
diff --git a/pkgs/by-name/li/libbitcoin-database/package.nix b/pkgs/by-name/li/libbitcoin-database/package.nix
new file mode 100644
index 000000000000..5cda5a40093c
--- /dev/null
+++ b/pkgs/by-name/li/libbitcoin-database/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  autoreconfHook,
+  boost,
+  libbitcoin,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libbitcoin-database";
+  version = "3.8.0";
+
+  src = fetchFromGitHub {
+    owner = "libbitcoin";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-Fx1xjfbf4VOula7TicyesYqac3rGBV1WssTYic0sJEk=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+  propagatedBuildInputs = [ libbitcoin ];
+
+  enableParallelBuilding = true;
+
+  configureFlags = [
+    "--with-tests=no"
+    "--with-boost=${boost.dev}"
+    "--with-boost-libdir=${boost.out}/lib"
+  ];
+
+  meta = with lib; {
+    description = "Bitcoin high performance blockchain database";
+    homepage = "https://libbitcoin.info/";
+    platforms = platforms.linux ++ platforms.darwin;
+    maintainers = with maintainers; [ jacekpoz ];
+    # AGPL with a lesser clause
+    license = licenses.agpl3Plus;
+  };
+}
diff --git a/pkgs/by-name/li/libbitcoin-node/package.nix b/pkgs/by-name/li/libbitcoin-node/package.nix
new file mode 100644
index 000000000000..bc0083c08d6d
--- /dev/null
+++ b/pkgs/by-name/li/libbitcoin-node/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  autoreconfHook,
+  boost,
+  libbitcoin,
+  libbitcoin-blockchain,
+  libbitcoin-network,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libbitcoin-node";
+  version = "3.8.0";
+
+  src = fetchFromGitHub {
+    owner = "libbitcoin";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-jFlA1v8q59atUpPLgNF7oyHK92EQNS+NPm548oQ3Kx0=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+  propagatedBuildInputs = [
+    libbitcoin
+    libbitcoin-blockchain
+    libbitcoin-network
+  ];
+
+  enableParallelBuilding = true;
+
+  configureFlags = [
+    "--with-tests=no"
+    "--with-boost=${boost.dev}"
+    "--with-boost-libdir=${boost.out}/lib"
+  ];
+
+  meta = with lib; {
+    description = "Bitcoin full node";
+    homepage = "https://libbitcoin.info/";
+    platforms = platforms.linux ++ platforms.darwin;
+    maintainers = with maintainers; [ jacekpoz ];
+    # AGPL with a lesser clause
+    license = licenses.agpl3Plus;
+  };
+}
diff --git a/pkgs/by-name/li/libbitcoin-server/package.nix b/pkgs/by-name/li/libbitcoin-server/package.nix
new file mode 100644
index 000000000000..075c1e87309c
--- /dev/null
+++ b/pkgs/by-name/li/libbitcoin-server/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  autoreconfHook,
+  boost,
+  libbitcoin,
+  libbitcoin-node,
+  libbitcoin-protocol,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libbitcoin-server";
+  version = "3.8.0";
+
+  src = fetchFromGitHub {
+    owner = "libbitcoin";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-AZWv1j1Vjj7vqSb5G8LPy4vi1uLiRJBQrlkk6UdT/JE=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+  propagatedBuildInputs = [
+    libbitcoin
+    libbitcoin-node
+    libbitcoin-protocol
+  ];
+
+  enableParallelBuilding = true;
+
+  configureFlags = [
+    "--with-tests=no"
+    "--with-boost=${boost.dev}"
+    "--with-boost-libdir=${boost.out}/lib"
+  ];
+
+  meta = with lib; {
+    description = "Bitcoin full node and query server";
+    homepage = "https://libbitcoin.info/";
+    platforms = platforms.linux ++ platforms.darwin;
+    maintainers = with maintainers; [ jacekpoz ];
+    # AGPL with a lesser clause
+    license = licenses.agpl3Plus;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a80d2fc17fa1..c06add26167c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28161,19 +28161,34 @@ with pkgs;
 
   json-plot = callPackage ../applications/graphics/json-plot { };
 
-  libbitcoin = callPackage ../tools/misc/libbitcoin/libbitcoin.nix {
+  libbitcoin            = callPackage ../tools/misc/libbitcoin/libbitcoin.nix {
     boost = boost175; # fatal error: 'boost/interprocess/detail/posix_time_types_wrk.hpp' file not found
   };
-  libbitcoin-protocol = callPackage ../tools/misc/libbitcoin/libbitcoin-protocol.nix {
+  libbitcoin-protocol   = callPackage ../tools/misc/libbitcoin/libbitcoin-protocol.nix {
     boost = boost175;
   };
-  libbitcoin-client   = callPackage ../tools/misc/libbitcoin/libbitcoin-client.nix {
+  libbitcoin-client     = callPackage ../tools/misc/libbitcoin/libbitcoin-client.nix {
     boost = boost175;
   };
-  libbitcoin-network  = callPackage ../tools/misc/libbitcoin/libbitcoin-network.nix {
+  libbitcoin-network    = callPackage ../tools/misc/libbitcoin/libbitcoin-network.nix {
     boost = boost175;
   };
-  libbitcoin-explorer = callPackage ../tools/misc/libbitcoin/libbitcoin-explorer.nix {
+  libbitcoin-explorer   = callPackage ../tools/misc/libbitcoin/libbitcoin-explorer.nix {
+    boost = boost175;
+  };
+  libbitcoin-blockchain = callPackage ../by-name/li/libbitcoin-blockchain/package.nix {
+    boost = boost175;
+  };
+  libbitcoin-consensus  = callPackage ../by-name/li/libbitcoin-consensus/package.nix {
+    boost = boost175;
+  };
+  libbitcoin-database   = callPackage ../by-name/li/libbitcoin-database/package.nix {
+    boost = boost175;
+  };
+  libbitcoin-node       = callPackage ../by-name/li/libbitcoin-node/package.nix {
+    boost = boost175;
+  };
+  libbitcoin-server     = callPackage ../by-name/li/libbitcoin-server/package.nix {
     boost = boost175;
   };
 
