From: "Azat Bahawi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/62] nfd: 22.12 -> 24.07
Date: Tue, 26 Dec 2023 13:38:11 +0000
Message-ID: <276919.patch.0ed8c50a9807@nixpkgs.nixlore.dev>
In-Reply-To: <276919@nixpkgs.nixlore.dev>
References: <276919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276919/commits/0ed8c50a9807201f4ff5495002f6bb7f466da535
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nfd/default.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/nfd/default.nix b/pkgs/servers/nfd/default.nix
index 850934f466a4..dd066fb5193b 100644
--- a/pkgs/servers/nfd/default.nix
+++ b/pkgs/servers/nfd/default.nix
@@ -16,18 +16,23 @@
 
 stdenv.mkDerivation rec {
   pname = "nfd";
-  version = "22.12";
+  version = "24.07";
 
   src = fetchFromGitHub {
     owner = "named-data";
     repo = lib.toUpper pname;
     rev = "NFD-${version}";
-    hash = "sha256-epY5qtET7rsKL3KIKvxfa+wF+AGZbYs+zRhy8SnIffk=";
+    hash = "sha256-iEI8iS0eLLVe6PkOiCHL3onYNVYVZ1ttmk/aWrBkDhg=";
     fetchSubmodules = true;
   };
 
+  postPatch = ''
+    # These tests fail because they try to check for user/group permissions.
+    rm tests/daemon/mgmt/general-config-section.t.cpp
+  '';
+
   nativeBuildInputs = [ pkg-config sphinx wafHook ];
-  buildInputs = [ libpcap ndn-cxx openssl websocketpp ] ++ lib.optional withSystemd systemd;
+  buildInputs = [ boost179 libpcap ndn-cxx openssl websocketpp ] ++ lib.optional withSystemd systemd;
 
   wafConfigureFlags = [
     "--boost-includes=${boost179.dev}/include"
@@ -39,8 +44,7 @@ stdenv.mkDerivation rec {
   checkPhase = ''
     runHook preCheck
     build/unit-tests-core
-    # build/unit-tests-daemon # 3 tests fail
-    build/unit-tests-rib
+    build/unit-tests-daemon
     build/unit-tests-tools
     runHook postCheck
   '';
