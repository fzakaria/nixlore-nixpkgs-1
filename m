From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] sysrepo: init at 2.2.150
Date: Fri, 16 Feb 2024 01:11:21 +0000
Message-ID: <289172.patch.d2a7bd56ce3e@nixpkgs.nixlore.dev>
In-Reply-To: <289172@nixpkgs.nixlore.dev>
References: <289172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289172/commits/d2a7bd56ce3e4271dc336f25d61cfd4f388b83af
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/sysrepo/sysrepo
Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
---
 pkgs/by-name/sy/sysrepo/package.nix | 48 +++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/sy/sysrepo/package.nix

diff --git a/pkgs/by-name/sy/sysrepo/package.nix b/pkgs/by-name/sy/sysrepo/package.nix
new file mode 100644
index 000000000000..42b527f68028
--- /dev/null
+++ b/pkgs/by-name/sy/sysrepo/package.nix
@@ -0,0 +1,48 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, pkg-config
+, libyang
+, pcre2
+, validatePkgConfig
+}:
+
+stdenv.mkDerivation rec {
+  pname = "sysrepo";
+  version = "2.2.150";
+
+  src = fetchFromGitHub {
+    owner = "sysrepo";
+    repo = "sysrepo";
+    rev = "v${version}";
+    hash = "sha256-4De10Lp4XCnphypzw1K+jY3LHbDd1FdP3cnu28BIFJg=";
+  };
+
+  postPatch = ''
+    substituteInPlace sysrepo.pc.in \
+      --replace "\''${prefix}/@CMAKE_INSTALL_LIBDIR@" "\''${prefix}/lib" \
+      --replace "\''${prefix}/@CMAKE_INSTALL_INCLUDEDIR@" "\''${prefix}/include"
+  '';
+
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    validatePkgConfig
+  ];
+
+  buildInputs = [
+    libyang
+    pcre2
+  ];
+
+  meta = with lib; {
+    description = "YANG-based configuration and operational state data store for Unix/Linux applications";
+    homepage = "https://github.com/sysrepo/sysrepo";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ raitobezarius ];
+    mainProgram = "sysrepo";
+    platforms = platforms.all;
+  };
+}
