From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] libnetconf2: init at 3.0.8
Date: Fri, 16 Feb 2024 01:11:20 +0000
Message-ID: <289172.patch.0ce20bf9a5b1@nixpkgs.nixlore.dev>
In-Reply-To: <289172@nixpkgs.nixlore.dev>
References: <289172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289172/commits/0ce20bf9a5b172ebb9e6b6c23a0ed24b2ab58d91
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/CESNET/libnetconf2
Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
---
 pkgs/by-name/li/libnetconf2/package.nix | 59 +++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/li/libnetconf2/package.nix

diff --git a/pkgs/by-name/li/libnetconf2/package.nix b/pkgs/by-name/li/libnetconf2/package.nix
new file mode 100644
index 000000000000..11433a34a4da
--- /dev/null
+++ b/pkgs/by-name/li/libnetconf2/package.nix
@@ -0,0 +1,59 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, openssl
+, libssh
+, curl
+, libyang
+, pcre2
+, libxcrypt
+, validatePkgConfig
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libnetconf2";
+  version = "3.0.8";
+
+  src = fetchFromGitHub {
+    owner = "CESNET";
+    repo = "libnetconf2";
+    rev = "v${version}";
+    hash = "sha256-MEub9bElAm8SIwRDUsAyURKeEF7cau/ZtmRNvlB3wn4=";
+  };
+
+  postPatch = ''
+    substituteInPlace libnetconf2.pc.in \
+      --replace "\''${prefix}/@CMAKE_INSTALL_LIBDIR@" "\''${prefix}/lib" \
+      --replace "\''${prefix}/@CMAKE_INSTALL_INCLUDEDIR@" "\''${prefix}/include"
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    validatePkgConfig
+  ];
+
+  buildInputs = [
+    openssl
+    libssh
+    curl
+    libyang
+    # Hidden dependencies but necessary ones
+    pcre2
+    libxcrypt
+  ];
+
+  meta = with lib; {
+    description = "C NETCONF library";
+    longDescription = ''
+      libnetconf2 is a NETCONF library in C intended for building NETCONF clients and
+      servers. NETCONF is the NETwork CONFiguration protocol introduced by
+      IETF in RFC 4741 and RFC 6241.
+    '';
+    homepage = "https://github.com/CESNET/libnetconf2";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ raitobezarius ];
+    mainProgram = "libnetconf2";
+    platforms = platforms.all;
+  };
+}
