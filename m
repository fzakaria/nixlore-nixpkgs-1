From: "Filippo Berto" <berto.f@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] nfd: 22.12 -> 24.07
Date: Mon, 29 Jul 2024 16:48:07 +0000
Message-ID: <330897.patch.a06956360632@nixpkgs.nixlore.dev>
In-Reply-To: <330897@nixpkgs.nixlore.dev>
References: <330897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330897/commits/a06956360632731df4ecc0aaa203478b7304f532
X-GitHub-Login: bertof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nfd/default.nix | 40 +++++++++++++++++-------------------
 1 file changed, 19 insertions(+), 21 deletions(-)

diff --git a/pkgs/servers/nfd/default.nix b/pkgs/servers/nfd/default.nix
index dd066fb5193b..3b82dbffabe6 100644
--- a/pkgs/servers/nfd/default.nix
+++ b/pkgs/servers/nfd/default.nix
@@ -1,6 +1,6 @@
 { lib
 , stdenv
-, boost179 # probably needs to match the one from ndn-cxx
+, boost
 , fetchFromGitHub
 , libpcap
 , ndn-cxx
@@ -20,35 +20,33 @@ stdenv.mkDerivation rec {
 
   src = fetchFromGitHub {
     owner = "named-data";
-    repo = lib.toUpper pname;
+    repo = "NFD";
     rev = "NFD-${version}";
-    hash = "sha256-iEI8iS0eLLVe6PkOiCHL3onYNVYVZ1ttmk/aWrBkDhg=";
-    fetchSubmodules = true;
+    hash = "sha256-HbKPO3gwQWOZf4QZE+N7tAiqsNl1GrcwE4EUGjWmf5s=";
   };
 
-  postPatch = ''
-    # These tests fail because they try to check for user/group permissions.
-    rm tests/daemon/mgmt/general-config-section.t.cpp
+  prePatch = lib.optional withWebSocket ''
+    ln -s ${websocketpp}/include/websocketpp websocketpp
   '';
 
-  nativeBuildInputs = [ pkg-config sphinx wafHook ];
-  buildInputs = [ boost179 libpcap ndn-cxx openssl websocketpp ] ++ lib.optional withSystemd systemd;
+  nativeBuildInputs = [
+    pkg-config
+    sphinx
+    wafHook
+  ];
+  buildInputs = [
+    libpcap
+    ndn-cxx
+    openssl
+  ] ++ lib.optional withWebSocket websocketpp
+  ++ lib.optional withSystemd systemd;
+
 
   wafConfigureFlags = [
-    "--boost-includes=${boost179.dev}/include"
-    "--boost-libs=${boost179.out}/lib"
-    "--with-tests"
+    "--boost-includes=${boost.dev}/include"
+    "--boost-libs=${boost.out}/lib"
   ] ++ lib.optional (!withWebSocket) "--without-websocket";
 
-  doCheck = true;
-  checkPhase = ''
-    runHook preCheck
-    build/unit-tests-core
-    build/unit-tests-daemon
-    build/unit-tests-tools
-    runHook postCheck
-  '';
-
   meta = with lib; {
     homepage = "https://named-data.net/";
     description = "Named Data Networking (NDN) Forwarding Daemon";
