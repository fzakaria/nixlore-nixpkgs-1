From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] bozohttpd: migrate to by-name
Date: Sun, 01 Sep 2024 15:28:24 +0000
Message-ID: <338834.patch.153d36c733c5@nixpkgs.nixlore.dev>
In-Reply-To: <338834@nixpkgs.nixlore.dev>
References: <338834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338834/commits/153d36c733c5c95ddfc87dc3565ab09f4adb2ccd
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bozohttpd/package.nix   | 84 +++++++++++++++++++++++++
 pkgs/servers/http/bozohttpd/default.nix | 84 -------------------------
 pkgs/top-level/all-packages.nix         |  3 +-
 3 files changed, 85 insertions(+), 86 deletions(-)
 create mode 100644 pkgs/by-name/bo/bozohttpd/package.nix
 delete mode 100644 pkgs/servers/http/bozohttpd/default.nix

diff --git a/pkgs/by-name/bo/bozohttpd/package.nix b/pkgs/by-name/bo/bozohttpd/package.nix
new file mode 100644
index 000000000000..0aad8168ffa8
--- /dev/null
+++ b/pkgs/by-name/bo/bozohttpd/package.nix
@@ -0,0 +1,84 @@
+{ lib
+, stdenv
+, fetchurl
+, bmake
+, groff
+, inetutils
+, wget
+, openssl
+, libxcrypt
+, minimal ? false
+, userSupport ? !minimal
+, cgiSupport ? !minimal
+, dirIndexSupport ? !minimal
+, dynamicContentSupport ? !minimal
+, sslSupport ? !minimal
+, luaSupport ? !minimal
+, lua
+, htpasswdSupport ? !minimal
+}:
+
+let inherit (lib) optional optionals;
+in
+stdenv.mkDerivation rec {
+  pname = "bozohttpd";
+  version = "20240126";
+
+  # bozohttpd is developed in-tree in pkgsrc, canonical hashes can be found at:
+  # http://cvsweb.netbsd.org/bsdweb.cgi/pkgsrc/www/bozohttpd/distinfo
+  src = fetchurl {
+    url = "http://eterna23.net/${pname}/${pname}-${version}.tar.bz2";
+    hash = "sha512-fr1PnyYAS3wkpmj/npRC3A87UL9LIXw4thlM4GfrtlJbuX5EkWGVJnHJW/EmYp7z+N91dcdRJgdO79l6WJsKpg==";
+  };
+
+  buildInputs = [ openssl libxcrypt ] ++ optional (luaSupport) lua;
+  nativeBuildInputs = [ bmake groff ];
+
+  COPTS = [
+    "-D_DEFAULT_SOURCE"
+    "-D_GNU_SOURCE"
+
+    # ensure that we can serve >2GB files even on 32-bit systems.
+    "-D_LARGEFILE_SOURCE"
+    "-D_FILE_OFFSET_BITS=64"
+
+    # unpackaged dependency: https://man.netbsd.org/blocklist.3
+    "-DNO_BLOCKLIST_SUPPORT"
+  ]
+  ++ optional (!userSupport) "-DNO_USER_SUPPORT"
+  ++ optional (!dirIndexSupport) "-DNO_DIRINDEX_SUPPORT"
+  ++ optional (!dynamicContentSupport) "-DNO_DYNAMIC_CONTENT"
+  ++ optional (!luaSupport) "-DNO_LUA_SUPPORT"
+  ++ optional (!sslSupport) "-DNO_SSL_SUPPORT"
+  ++ optional (!cgiSupport) "-DNO_CGIBIN_SUPPORT"
+  ++ optional (htpasswdSupport) "-DDO_HTPASSWD";
+
+  _LDADD = [ "-lm" ]
+    ++ optional (stdenv.hostPlatform.libc != "libSystem") "-lcrypt"
+    ++ optional (luaSupport) "-llua"
+    ++ optionals (sslSupport) [ "-lssl" "-lcrypto" ];
+  makeFlags = [ "LDADD=$(_LDADD)" ];
+
+  doCheck = true;
+  nativeCheckInputs = [ inetutils wget ];
+  checkFlags = optional (!cgiSupport) "CGITESTS=";
+
+  meta = with lib; {
+    description = "Bozotic HTTP server; small and secure";
+    longDescription = ''
+      bozohttpd is a small and secure HTTP version 1.1 server. Its main
+      feature is the lack of features, reducing the code size and improving
+      verifiability.
+
+      It supports CGI/1.1, HTTP/1.1, HTTP/1.0, HTTP/0.9, ~user translations,
+      virtual hosting support, as well as multiple IP-based servers on a
+      single machine. It is capable of servicing pages via the IPv6 protocol.
+      It has SSL support. It has no configuration file by design.
+    '';
+    homepage = "http://www.eterna.com.au/bozohttpd/";
+    changelog = "http://www.eterna.com.au/bozohttpd/CHANGES";
+    license = licenses.bsd2;
+    maintainers = [ maintainers.embr ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/servers/http/bozohttpd/default.nix b/pkgs/servers/http/bozohttpd/default.nix
deleted file mode 100644
index 0aad8168ffa8..000000000000
--- a/pkgs/servers/http/bozohttpd/default.nix
+++ /dev/null
@@ -1,84 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-, bmake
-, groff
-, inetutils
-, wget
-, openssl
-, libxcrypt
-, minimal ? false
-, userSupport ? !minimal
-, cgiSupport ? !minimal
-, dirIndexSupport ? !minimal
-, dynamicContentSupport ? !minimal
-, sslSupport ? !minimal
-, luaSupport ? !minimal
-, lua
-, htpasswdSupport ? !minimal
-}:
-
-let inherit (lib) optional optionals;
-in
-stdenv.mkDerivation rec {
-  pname = "bozohttpd";
-  version = "20240126";
-
-  # bozohttpd is developed in-tree in pkgsrc, canonical hashes can be found at:
-  # http://cvsweb.netbsd.org/bsdweb.cgi/pkgsrc/www/bozohttpd/distinfo
-  src = fetchurl {
-    url = "http://eterna23.net/${pname}/${pname}-${version}.tar.bz2";
-    hash = "sha512-fr1PnyYAS3wkpmj/npRC3A87UL9LIXw4thlM4GfrtlJbuX5EkWGVJnHJW/EmYp7z+N91dcdRJgdO79l6WJsKpg==";
-  };
-
-  buildInputs = [ openssl libxcrypt ] ++ optional (luaSupport) lua;
-  nativeBuildInputs = [ bmake groff ];
-
-  COPTS = [
-    "-D_DEFAULT_SOURCE"
-    "-D_GNU_SOURCE"
-
-    # ensure that we can serve >2GB files even on 32-bit systems.
-    "-D_LARGEFILE_SOURCE"
-    "-D_FILE_OFFSET_BITS=64"
-
-    # unpackaged dependency: https://man.netbsd.org/blocklist.3
-    "-DNO_BLOCKLIST_SUPPORT"
-  ]
-  ++ optional (!userSupport) "-DNO_USER_SUPPORT"
-  ++ optional (!dirIndexSupport) "-DNO_DIRINDEX_SUPPORT"
-  ++ optional (!dynamicContentSupport) "-DNO_DYNAMIC_CONTENT"
-  ++ optional (!luaSupport) "-DNO_LUA_SUPPORT"
-  ++ optional (!sslSupport) "-DNO_SSL_SUPPORT"
-  ++ optional (!cgiSupport) "-DNO_CGIBIN_SUPPORT"
-  ++ optional (htpasswdSupport) "-DDO_HTPASSWD";
-
-  _LDADD = [ "-lm" ]
-    ++ optional (stdenv.hostPlatform.libc != "libSystem") "-lcrypt"
-    ++ optional (luaSupport) "-llua"
-    ++ optionals (sslSupport) [ "-lssl" "-lcrypto" ];
-  makeFlags = [ "LDADD=$(_LDADD)" ];
-
-  doCheck = true;
-  nativeCheckInputs = [ inetutils wget ];
-  checkFlags = optional (!cgiSupport) "CGITESTS=";
-
-  meta = with lib; {
-    description = "Bozotic HTTP server; small and secure";
-    longDescription = ''
-      bozohttpd is a small and secure HTTP version 1.1 server. Its main
-      feature is the lack of features, reducing the code size and improving
-      verifiability.
-
-      It supports CGI/1.1, HTTP/1.1, HTTP/1.0, HTTP/0.9, ~user translations,
-      virtual hosting support, as well as multiple IP-based servers on a
-      single machine. It is capable of servicing pages via the IPv6 protocol.
-      It has SSL support. It has no configuration file by design.
-    '';
-    homepage = "http://www.eterna.com.au/bozohttpd/";
-    changelog = "http://www.eterna.com.au/bozohttpd/CHANGES";
-    license = licenses.bsd2;
-    maintainers = [ maintainers.embr ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f9cb26f34e8f..79e9f8ee60d3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4226,8 +4226,7 @@ with pkgs;
 
   boxfs = callPackage ../tools/filesystems/boxfs { };
 
-  bozohttpd = callPackage ../servers/http/bozohttpd { };
-  bozohttpd-minimal = callPackage ../servers/http/bozohttpd { minimal = true; };
+  bozohttpd-minimal = bozohttpd.override { minimal = true; };
 
   brasero-original = lowPrio (callPackage ../tools/cd-dvd/brasero { });
 
