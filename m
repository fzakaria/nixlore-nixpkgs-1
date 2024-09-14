From: "BarrOff" <58253563+BarrOff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libnss_nis: init at 3.2
Date: Sat, 14 Sep 2024 16:08:48 +0000
Message-ID: <341870.patch.e3f4aae37e1d@nixpkgs.nixlore.dev>
In-Reply-To: <341870@nixpkgs.nixlore.dev>
References: <341870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341870/commits/e3f4aae37e1d9ba074e1a956a20c3f93103cf7eb
X-GitHub-Login: BarrOff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libnss_nis/package.nix | 44 ++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/li/libnss_nis/package.nix

diff --git a/pkgs/by-name/li/libnss_nis/package.nix b/pkgs/by-name/li/libnss_nis/package.nix
new file mode 100644
index 000000000000..7ac586d41aec
--- /dev/null
+++ b/pkgs/by-name/li/libnss_nis/package.nix
@@ -0,0 +1,44 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  autoreconfHook,
+  libxcrypt,
+  libnsl,
+  libtirpc,
+  pkg-config,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libnss_nis";
+  version = "3.2";
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    libxcrypt
+    libnsl
+    libtirpc
+  ];
+
+  src = fetchFromGitHub {
+    owner = "thkukuk";
+    repo = "libnss_nis";
+    rev = "v${version}";
+    hash = "sha256-dt5wL+v98Heg6395BOwNssXLXmoOKFnRXGqlOknYYPs=";
+  };
+
+  outputs = [ "out" ];
+
+  meta = {
+    description = "NSS module for glibc, to provide NIS support for glibc";
+    changelog = "https://github.com/thkukuk/libnss_nis/blob/master/NEWS";
+    homepage = "https://github.com/thkukuk/libnss_nis";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [ BarrOff ];
+    platforms = lib.platforms.linux;
+  };
+}
