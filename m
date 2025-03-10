From: "Sandeep Patel" <96694484+sandptel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] i3xrocks: init at 1.3.6-1
Date: Mon, 10 Mar 2025 08:54:15 +0000
Message-ID: <388629.patch.d24a5ddfdfb7@nixpkgs.nixlore.dev>
In-Reply-To: <388629@nixpkgs.nixlore.dev>
References: <388629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388629/commits/d24a5ddfdfb7840c8f62d1a293aea52e79706645
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/i3/i3xrocks/package.nix | 48 ++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/i3/i3xrocks/package.nix

diff --git a/pkgs/by-name/i3/i3xrocks/package.nix b/pkgs/by-name/i3/i3xrocks/package.nix
new file mode 100644
index 000000000000..a071a6254d19
--- /dev/null
+++ b/pkgs/by-name/i3/i3xrocks/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoconf,
+  automake,
+  pkg-config,
+  xcbutilxrm,
+  xorg,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "i3xrocks";
+  version = "1.3.6-1";
+
+  src = fetchFromGitHub {
+    owner = "regolith-linux";
+    repo = "i3xrocks";
+    rev = "v${version}";
+    hash = "sha256-qZWuYRwgSNVURxaZDzBU6yUcpIMUeGZg3HXlI8KzyX4=";
+  };
+
+  buildInputs = [
+    autoconf
+    automake
+    pkg-config
+    xcbutilxrm
+    xorg.xcbutil
+  ];
+
+  configurePhase = ''
+    ./autogen.sh
+    ./configure --prefix=$out
+  '';
+
+  buildPhase = ''
+    make
+  '';
+
+  meta = {
+    description = "A fork of i3blocks that can read Xresources";
+    homepage = "https://github.com/regolith-linux/i3xrocks";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ sandptel ];
+    mainProgram = "i3xrocks";
+    platforms = lib.platforms.linux;
+  };
+}
