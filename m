From: "fly" <merspieler@alwaysdata.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] seadrive-fuse: Init at 2.0.16
Date: Sat, 13 Apr 2024 17:55:17 +0000
Message-ID: <303872.patch.8e7e18e16105@nixpkgs.nixlore.dev>
In-Reply-To: <303872@nixpkgs.nixlore.dev>
References: <303872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303872/commits/8e7e18e161057e35f5c6b6a7e78b52c2f8b164be
X-GitHub-Login: merspieler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: fly <merspieler@alwaysdata.com>
---
 pkgs/by-name/se/seadrive-fuse/package.nix | 62 +++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/se/seadrive-fuse/package.nix

diff --git a/pkgs/by-name/se/seadrive-fuse/package.nix b/pkgs/by-name/se/seadrive-fuse/package.nix
new file mode 100644
index 000000000000..25f394f8df10
--- /dev/null
+++ b/pkgs/by-name/se/seadrive-fuse/package.nix
@@ -0,0 +1,62 @@
+{ fetchFromGitHub
+, pkg-config
+, stdenv
+, autoreconfHook
+, lib
+# Package dependencies
+, libsearpc
+, libselinux
+, libuuid
+, pcre
+, libtool
+, libevent
+, sqlite
+, openssl
+, fuse
+, vala
+, intltool
+, jansson
+, curl
+, python3
+}:
+
+stdenv.mkDerivation rec {
+  pname = "seadrive-fuse";
+  version = "2.0.16";
+
+  src = fetchFromGitHub {
+    owner = "haiwen";
+    repo = "seadrive-fuse";
+    rev = "v${version}";
+    sha256 = "072sx4wvj3gbslv3hn4sifr28fy812b8aja9d7phl1w4yix9l55z";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+  buildInputs = [
+    libsearpc
+    libselinux
+    libuuid # Satisfies the 'mount' package requirement. Contains 'mount.pc'
+    pcre
+    libtool
+    libevent
+    sqlite
+    openssl
+    fuse
+    vala
+    intltool
+    jansson
+    curl
+    python3
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/haiwen/seadrive-fuse";
+    description = "SeaDrive daemon with FUSE interface";
+    license = licenses.gpl3Only;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ nayala ];
+  };
+}
