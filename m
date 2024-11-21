From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/24] fetchmail: move to by-name
Date: Thu, 21 Nov 2024 07:28:27 +0000
Message-ID: <357786.patch.a9da8386cc3a@nixpkgs.nixlore.dev>
In-Reply-To: <357786@nixpkgs.nixlore.dev>
References: <357786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357786/commits/a9da8386cc3a897a2e23525407250d7604fa0ee2
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/fetchmail/default.nix | 31 ----------------
 pkgs/applications/misc/fetchmail/v7.nix      | 37 --------------------
 pkgs/by-name/fe/fetchmail/package.nix        | 31 ++++++++++++++++
 pkgs/by-name/fe/fetchmail/v7.nix             | 37 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  1 -
 5 files changed, 68 insertions(+), 69 deletions(-)
 delete mode 100644 pkgs/applications/misc/fetchmail/default.nix
 delete mode 100644 pkgs/applications/misc/fetchmail/v7.nix
 create mode 100644 pkgs/by-name/fe/fetchmail/package.nix
 create mode 100644 pkgs/by-name/fe/fetchmail/v7.nix

diff --git a/pkgs/applications/misc/fetchmail/default.nix b/pkgs/applications/misc/fetchmail/default.nix
deleted file mode 100644
index a949d492b29f..000000000000
--- a/pkgs/applications/misc/fetchmail/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ lib, stdenv, fetchurl, openssl, python3 }:
-
-stdenv.mkDerivation rec {
-  pname = "fetchmail";
-  version = "6.4.39";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/fetchmail/fetchmail-${version}.tar.xz";
-    sha256 = "sha256-dRCaHzB7U4FV+gX17ymOgpjLTerpWu0kwWs402/woYY=";
-  };
-
-  buildInputs = [ openssl python3 ];
-
-  configureFlags = [ "--with-ssl=${openssl.dev}" ];
-
-  meta = with lib; {
-    homepage = "https://www.fetchmail.info/";
-    description = "Full-featured remote-mail retrieval and forwarding utility";
-    longDescription = ''
-      A full-featured, robust, well-documented remote-mail retrieval and
-      forwarding utility intended to be used over on-demand TCP/IP links
-      (such as SLIP or PPP connections). It supports every remote-mail
-      protocol now in use on the Internet: POP2, POP3, RPOP, APOP, KPOP,
-      all flavors of IMAP, ETRN, and ODMR. It can even support IPv6 and
-      IPSEC.
-    '';
-    platforms = platforms.unix;
-    license = licenses.gpl2Plus;
-    mainProgram = "fetchmail";
-  };
-}
diff --git a/pkgs/applications/misc/fetchmail/v7.nix b/pkgs/applications/misc/fetchmail/v7.nix
deleted file mode 100644
index 69235f454133..000000000000
--- a/pkgs/applications/misc/fetchmail/v7.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{ lib, stdenv, pkgs }:
-
-stdenv.mkDerivation {
-  pname = "fetchmail";
-  version = "unstable-2022-05-26";
-
-  src = pkgs.fetchFromGitLab {
-    owner = "fetchmail";
-    repo = "fetchmail";
-    rev = "30b368fb8660d8fec08be1cdf2606c160b4bcb80";
-    hash = "sha256-83D2YlFCODK2YD+oLICdim2NtNkkJU67S3YLi8Q6ga8=";
-  };
-
-  buildInputs = with pkgs; [ openssl python3 ];
-  nativeBuildInputs = with pkgs; [ autoreconfHook pkg-config bison flex ];
-
-  configureFlags = [ "--with-ssl=${pkgs.openssl.dev}" ];
-
-  postInstall = ''
-    cp -a contrib/. $out/share/fetchmail-contrib
-  '';
-
-  meta = with lib; {
-    homepage = "https://www.fetchmail.info/";
-    description = "Full-featured remote-mail retrieval and forwarding utility";
-    longDescription = ''
-      A full-featured, robust, well-documented remote-mail retrieval and
-      forwarding utility intended to be used over on-demand TCP/IP links
-      (such as SLIP or PPP connections). It supports every remote-mail
-      protocol now in use on the Internet: POP2, POP3, RPOP, APOP, KPOP,
-      all flavors of IMAP, ETRN, and ODMR. It can even support IPv6 and
-      IPSEC.
-    '';
-    platforms = platforms.unix;
-    license = licenses.gpl2Plus;
-  };
-}
diff --git a/pkgs/by-name/fe/fetchmail/package.nix b/pkgs/by-name/fe/fetchmail/package.nix
new file mode 100644
index 000000000000..a949d492b29f
--- /dev/null
+++ b/pkgs/by-name/fe/fetchmail/package.nix
@@ -0,0 +1,31 @@
+{ lib, stdenv, fetchurl, openssl, python3 }:
+
+stdenv.mkDerivation rec {
+  pname = "fetchmail";
+  version = "6.4.39";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/fetchmail/fetchmail-${version}.tar.xz";
+    sha256 = "sha256-dRCaHzB7U4FV+gX17ymOgpjLTerpWu0kwWs402/woYY=";
+  };
+
+  buildInputs = [ openssl python3 ];
+
+  configureFlags = [ "--with-ssl=${openssl.dev}" ];
+
+  meta = with lib; {
+    homepage = "https://www.fetchmail.info/";
+    description = "Full-featured remote-mail retrieval and forwarding utility";
+    longDescription = ''
+      A full-featured, robust, well-documented remote-mail retrieval and
+      forwarding utility intended to be used over on-demand TCP/IP links
+      (such as SLIP or PPP connections). It supports every remote-mail
+      protocol now in use on the Internet: POP2, POP3, RPOP, APOP, KPOP,
+      all flavors of IMAP, ETRN, and ODMR. It can even support IPv6 and
+      IPSEC.
+    '';
+    platforms = platforms.unix;
+    license = licenses.gpl2Plus;
+    mainProgram = "fetchmail";
+  };
+}
diff --git a/pkgs/by-name/fe/fetchmail/v7.nix b/pkgs/by-name/fe/fetchmail/v7.nix
new file mode 100644
index 000000000000..69235f454133
--- /dev/null
+++ b/pkgs/by-name/fe/fetchmail/v7.nix
@@ -0,0 +1,37 @@
+{ lib, stdenv, pkgs }:
+
+stdenv.mkDerivation {
+  pname = "fetchmail";
+  version = "unstable-2022-05-26";
+
+  src = pkgs.fetchFromGitLab {
+    owner = "fetchmail";
+    repo = "fetchmail";
+    rev = "30b368fb8660d8fec08be1cdf2606c160b4bcb80";
+    hash = "sha256-83D2YlFCODK2YD+oLICdim2NtNkkJU67S3YLi8Q6ga8=";
+  };
+
+  buildInputs = with pkgs; [ openssl python3 ];
+  nativeBuildInputs = with pkgs; [ autoreconfHook pkg-config bison flex ];
+
+  configureFlags = [ "--with-ssl=${pkgs.openssl.dev}" ];
+
+  postInstall = ''
+    cp -a contrib/. $out/share/fetchmail-contrib
+  '';
+
+  meta = with lib; {
+    homepage = "https://www.fetchmail.info/";
+    description = "Full-featured remote-mail retrieval and forwarding utility";
+    longDescription = ''
+      A full-featured, robust, well-documented remote-mail retrieval and
+      forwarding utility intended to be used over on-demand TCP/IP links
+      (such as SLIP or PPP connections). It supports every remote-mail
+      protocol now in use on the Internet: POP2, POP3, RPOP, APOP, KPOP,
+      all flavors of IMAP, ETRN, and ODMR. It can even support IPv6 and
+      IPSEC.
+    '';
+    platforms = platforms.unix;
+    license = licenses.gpl2Plus;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8e156edec1f6..4d5bfc9c671d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13885,7 +13885,6 @@ with pkgs;
 
   fdr = libsForQt5.callPackage ../applications/science/programming/fdr { };
 
-  fetchmail = callPackage ../applications/misc/fetchmail { };
   fetchmail_7 = callPackage ../applications/misc/fetchmail/v7.nix { };
 
   finalfrontier = callPackage ../applications/science/machine-learning/finalfrontier {
