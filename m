From: "tu-maurice" <valentin.gehrke@zom.bi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prayer: use html-tidy 5.6
Date: Tue, 07 Nov 2023 19:49:10 +0000
Message-ID: <266129.patch.d6d0823dff59@nixpkgs.nixlore.dev>
In-Reply-To: <266129@nixpkgs.nixlore.dev>
References: <266129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266129/commits/d6d0823dff5977f22d40e3770e3143a3a2b34ae2
X-GitHub-Login: tu-maurice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/html-tidy/5.6.nix | 42 +++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  9 ++++++-
 2 files changed, 50 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/tools/text/html-tidy/5.6.nix

diff --git a/pkgs/tools/text/html-tidy/5.6.nix b/pkgs/tools/text/html-tidy/5.6.nix
new file mode 100644
index 000000000000..e72edc1ff60f
--- /dev/null
+++ b/pkgs/tools/text/html-tidy/5.6.nix
@@ -0,0 +1,42 @@
+{ lib, stdenv, fetchFromGitHub, fetchpatch, cmake, libxslt, html-tidy }:
+
+stdenv.mkDerivation rec {
+  pname = "html-tidy";
+  version = "5.6.0";
+
+  src = fetchFromGitHub {
+    owner = "htacg";
+    repo = "tidy-html5";
+    rev = version;
+    hash = "sha256-M3kOhy/gZn30QQVtVLB/C0dDX+K//R84wEut0AorJ3A=";
+  };
+
+  # https://github.com/htacg/tidy-html5/pull/1036
+  patches = (fetchpatch {
+    url = "https://github.com/htacg/tidy-html5/commit/e9aa038bd06bd8197a0dc049380bc2945ff55b29.diff";
+    sha256 = "sha256-Q2GjinNBWLL+HXUtslzDJ7CJSTflckbjweiSMCnIVwg=";
+  });
+
+  nativeBuildInputs = [ cmake libxslt/*manpage*/ ]
+    ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) html-tidy;
+
+  cmakeFlags = lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+    "-DHOST_TIDY=tidy"
+  ];
+
+  # ATM bin/tidy is statically linked, as upstream provides no other option yet.
+  # https://github.com/htacg/tidy-html5/issues/326#issuecomment-160322107
+
+  meta = with lib; {
+    description = "A HTML validator and `tidier'";
+    longDescription = ''
+      HTML Tidy is a command-line tool and C library that can be
+      used to validate and fix HTML data.
+    '';
+    license = licenses.libpng; # very close to it - the 3 clauses are identical
+    homepage = "http://html-tidy.org";
+    platforms = platforms.all;
+    maintainers = with maintainers; [];
+    mainProgram = "tidy";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2e848b866608..edea075575e0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14673,6 +14673,7 @@ with pkgs;
   html2text = callPackage ../tools/text/html2text { };
 
   html-tidy = callPackage ../tools/text/html-tidy { };
+  html-tidy_5_6 = callPackage ../tools/text/html-tidy/5.6.nix { };
 
   html-xml-utils = callPackage ../tools/text/xml/html-xml-utils { };
 
@@ -28567,7 +28568,13 @@ with pkgs;
 
   pps-tools = callPackage ../os-specific/linux/pps-tools { };
 
-  prayer = callPackage ../servers/prayer { };
+  prayer = callPackage ../servers/prayer {
+    # 2023-07-11: prayer uses internal functions of html-tidy which have become
+    # hidden after version 5.6. There are no public equivalents of all the
+    # internal functions used by pray, so using an older version of html-tidy is
+    # the only way to keep prayer alive.
+    html-tidy = html-tidy_5_6;
+  };
 
   procps = if stdenv.isLinux
     then callPackage ../os-specific/linux/procps-ng { }
