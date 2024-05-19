From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] liborcus: init at 0.19.2
Date: Sun, 19 May 2024 22:11:07 +0000
Message-ID: <312998.patch.91174e6a2cc6@nixpkgs.nixlore.dev>
In-Reply-To: <312998@nixpkgs.nixlore.dev>
References: <312998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312998/commits/91174e6a2cc65438a17f9ddfb2c6075a4d0cf233
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liborcus/package.nix | 45 ++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/li/liborcus/package.nix

diff --git a/pkgs/by-name/li/liborcus/package.nix b/pkgs/by-name/li/liborcus/package.nix
new file mode 100644
index 000000000000..daac73da7079
--- /dev/null
+++ b/pkgs/by-name/li/liborcus/package.nix
@@ -0,0 +1,45 @@
+{ lib
+, stdenv
+, fetchFromGitLab
+, autoreconfHook
+, pkg-config
+, boost
+, libixion
+, mdds
+, python3
+, zlib
+}:
+
+stdenv.mkDerivation rec {
+  pname = "liborcus";
+  version = "0.19.2";
+
+  src = fetchFromGitLab {
+    owner = "orcus";
+    repo = "orcus";
+    rev = version;
+    hash = "sha256-+9C52H99c/kL5DEIoXV+WcLnTftRbicRLQN/FdIXBw8=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    boost
+    libixion
+    mdds
+    python3
+    zlib
+  ];
+
+  meta = with lib; {
+    description = "Collection of parsers and import filters for spreadsheet documents";
+    homepage = "https://gitlab.com/orcus/orcus";
+    changelog = "https://gitlab.com/orcus/orcus/-/blob/${src.rev}/CHANGELOG";
+    license = licenses.mpl20;
+    maintainers = [];
+    platforms = platforms.all;
+  };
+}
