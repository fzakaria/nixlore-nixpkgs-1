From: "MarcFontaine" <MarcFontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libacars: init at 2.2.0
Date: Sun, 27 Apr 2025 19:42:41 +0000
Message-ID: <402348.patch.62a10d9cbeb1@nixpkgs.nixlore.dev>
In-Reply-To: <402348@nixpkgs.nixlore.dev>
References: <402348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402348/commits/62a10d9cbeb1cfe761fb01edbda15790c13a9014
X-GitHub-Login: MarcFontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libacars/package.nix | 33 ++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/li/libacars/package.nix

diff --git a/pkgs/by-name/li/libacars/package.nix b/pkgs/by-name/li/libacars/package.nix
new file mode 100644
index 000000000000..0d2cd6b4bd03
--- /dev/null
+++ b/pkgs/by-name/li/libacars/package.nix
@@ -0,0 +1,33 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+}:
+stdenv.mkDerivation rec {
+  pname = "libacars";
+  version = "2.2.0";
+
+  src = fetchFromGitHub {
+    owner = "szpajder";
+    repo = "libacars";
+    tag = "v${version}";
+    hash = "sha256-2n1tuKti8Zn5UzQHmRdvW5Q+x4CXS9QuPHFQ+DFriiE=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  cmakeFlags = [
+    "-DCMAKE_INSTALL_LIBDIR=lib"
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/szpajder/libacars";
+    description = "Aircraft Communications Addressing and Reporting System (ACARS) message decoder";
+    license = licenses.mit;
+    platforms = platforms.unix;
+    maintainers = [ maintainers.mafo ];
+  };
+}
