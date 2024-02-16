From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] netopeer2: init at 2.2.13
Date: Fri, 16 Feb 2024 01:11:22 +0000
Message-ID: <289172.patch.b8c388e45a27@nixpkgs.nixlore.dev>
In-Reply-To: <289172@nixpkgs.nixlore.dev>
References: <289172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289172/commits/b8c388e45a27b0812dab57e06094039aeed3b159
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/CESNET/Netopeer2
Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
---
 pkgs/by-name/ne/netopeer2/package.nix | 65 +++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/ne/netopeer2/package.nix

diff --git a/pkgs/by-name/ne/netopeer2/package.nix b/pkgs/by-name/ne/netopeer2/package.nix
new file mode 100644
index 000000000000..6fbc84bc72e9
--- /dev/null
+++ b/pkgs/by-name/ne/netopeer2/package.nix
@@ -0,0 +1,65 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, pkg-config
+, libnetconf2
+, sysrepo
+, systemdMinimal
+, libyang
+, openssl
+, libssh
+, pcre2
+, cmocka
+}:
+
+stdenv.mkDerivation rec {
+  pname = "netopeer2";
+  version = "2.2.13";
+
+  src = fetchFromGitHub {
+    owner = "CESNET";
+    repo = "Netopeer2";
+    rev = "v${version}";
+    hash = "sha256-eStuZT+EGfEH5VC0GicIM71N26ZGhj0SK+40fTW1cZw=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    libnetconf2
+    sysrepo
+    systemdMinimal
+    libyang
+    openssl
+    libssh
+    pcre2
+    # For tests
+    cmocka
+  ];
+
+  cmakeFlags = [
+    # This will break cross compilation otherwise
+    # and try to manipulate a global state (to install sysrepo modules).
+    "-DSYSREPO_SETUP=OFF"
+  ];
+
+  meta = with lib; {
+    description = "NETCONF toolset";
+    longDescription = ''
+      Netopeer2 is a server for implementing network configuration management
+      based on the NETCONF Protocol. This is the second generation, originally
+      available as the Netopeer project.
+
+      It contains also the command-line tool `netopeer2-cli`.
+    '';
+    homepage = "https://github.com/CESNET/Netopeer2";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ raitobezarius ];
+    mainProgram = "netopeer2";
+    platforms = platforms.all;
+  };
+}
