From: "Ali Rizvi" <perm-iterate-0b@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] libtatsu: init at 1.0.3-unstable-2024-09-25
Date: Thu, 19 Sep 2024 05:10:37 +0000
Message-ID: <342961.patch.26219f2b7f35@nixpkgs.nixlore.dev>
In-Reply-To: <342961@nixpkgs.nixlore.dev>
References: <342961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342961/commits/26219f2b7f356f885b14b732c1b94fe0c710830e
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
index 000000000000..d31b5ffb829c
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
+  version = "1.0.3-unstable-2024-09-25";
+
+  src = fetchFromGitHub {
+    owner = "libimobiledevice";
+    repo = "libtatsu";
+    rev = "263f3b315d17cdd500b46bb122163df162f769e0";
+    hash = "sha256-LnjHAgzL+EsxLyRRkVP40Iuhsi/YO8HDwVd98eV7UEI=";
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
