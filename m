From: "Ali Rizvi" <perm-iterate-0b@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] libtatsu: init at 1.0.4-unstable-2024-10-10
Date: Fri, 18 Oct 2024 16:05:21 +0000
Message-ID: <349567.patch.e6a2d036d250@nixpkgs.nixlore.dev>
In-Reply-To: <349567@nixpkgs.nixlore.dev>
References: <349567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349567/commits/e6a2d036d250af5d83a173b80bc79b2323107c6a
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libtatsu/package.nix | 47 ++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/li/libtatsu/package.nix

diff --git a/pkgs/by-name/li/libtatsu/package.nix b/pkgs/by-name/li/libtatsu/package.nix
new file mode 100644
index 000000000000..2723aeeab822
--- /dev/null
+++ b/pkgs/by-name/li/libtatsu/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  unstableGitUpdater,
+
+  autoreconfHook,
+  pkg-config,
+
+  curl,
+  libplist,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libtatsu";
+  version = "1.0.4-unstable-2024-10-10";
+
+  src = fetchFromGitHub {
+    owner = "libimobiledevice";
+    repo = "libtatsu";
+    rev = "ec295dd6585a900207125d41fab8535ce0c8d3dc";
+    hash = "sha256-xp0he1MFaIk2DUCsgs/pTmGEpLwQBiTPf/hTKSA17YE=";
+  };
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    curl
+    libplist
+  ];
+
+  preAutoreconf = ''
+    export RELEASE_VERSION=${finalAttrs.version}
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/libimobiledevice/libtatsu";
+    description = "Library handling the communication with Apple's Tatsu Signing Server (TSS).";
+    license = licenses.lgpl21Only;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ frontear ];
+  };
+})
