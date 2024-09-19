From: "Ali Rizvi" <perm-iterate-0b@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] libtatsu: init at 1.0.3-unstable-2024-09-18
Date: Thu, 19 Sep 2024 00:17:59 +0000
Message-ID: <342912.patch.b24dfb7fcf43@nixpkgs.nixlore.dev>
In-Reply-To: <342912@nixpkgs.nixlore.dev>
References: <342912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342912/commits/b24dfb7fcf437b2b68d0c83a302c8632cb75021e
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libtatsu/package.nix | 48 ++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/li/libtatsu/package.nix

diff --git a/pkgs/by-name/li/libtatsu/package.nix b/pkgs/by-name/li/libtatsu/package.nix
new file mode 100644
index 000000000000..c32e221efd0e
--- /dev/null
+++ b/pkgs/by-name/li/libtatsu/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  pkg-config,
+  libplist,
+  curl,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libtatsu";
+  version = "1.0.3-unstable-2024-09-18";
+
+  src = fetchFromGitHub {
+    owner = "libimobiledevice";
+    repo = "libtatsu";
+    rev = "1e161fc19566260b195887804ec746636635af64";
+    hash = "sha256-DBXmYaT6SO7eSTTUrU/iQY59bpbEoTkOulJtWw8mYkQ=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  propagatedBuildInputs = [
+    libplist
+  ];
+
+  buildInputs = [
+    curl
+  ];
+
+  preAutoreconf = ''
+    export RELEASE_VERSION=${finalAttrs.version}
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/libimobiledevice/libtatsu";
+    description = "Library handling the communication with Apple's Tatsu Signing Server (TSS).";
+    longDescription = ''
+      The main purpose of this library is to allow creating TSS request payloads, sending them to Apple's TSS server, and retrieving and processing the response.
+    '';
+    license = licenses.lgpl21;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ frontear ];
+  };
+})
