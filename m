From: =?utf-8?b?S2lsaWFuICJDYWbDqUhhaW5lIiBHVUlMTEFVTUU=?= <kilian.guillaume@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] litmus: init at 0.13
Date: Sat, 21 Oct 2023 12:50:37 +0000
Message-ID: <262538.patch.e8df1c520d66@nixpkgs.nixlore.dev>
In-Reply-To: <262538@nixpkgs.nixlore.dev>
References: <262538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262538/commits/e8df1c520d66242df38f6c3f9e9f05b89ee5591e
X-GitHub-Login: cafehaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/litmus/default.nix | 19 +++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/tools/networking/litmus/default.nix

diff --git a/pkgs/tools/networking/litmus/default.nix b/pkgs/tools/networking/litmus/default.nix
new file mode 100644
index 000000000000..07000db19f48
--- /dev/null
+++ b/pkgs/tools/networking/litmus/default.nix
@@ -0,0 +1,19 @@
+{ stdenv, lib, fetchurl,  }:
+
+stdenv.mkDerivation rec {
+  pname = "litmus";
+  version = "0.13";
+
+  src = fetchurl {
+    url = "http://www.webdav.org/neon/litmus/litmus-${version}.tar.gz";
+    hash = "sha256-CdYVlYEhcGRE22fgnEDfX3U8zx+hSEb960OSmKqaw/8=";
+  };
+
+  meta = with lib; {
+    homepage = "http://www.webdav.org/neon/litmus/";
+    description = "WebDAV server test suite";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ cafehaine ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 625231f13365..7f38356a669f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1902,6 +1902,8 @@ with pkgs;
 
   linux-router-without-wifi = linux-router.override { useWifiDependencies = false; };
 
+  litmus = callPackage ../tools/networking/litmus { };
+
   markdownlint-cli = callPackage ../tools/text/markdownlint-cli { };
 
   markdownlint-cli2 = callPackage ../tools/text/markdownlint-cli2 { };
