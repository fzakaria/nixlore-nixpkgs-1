From: "Leon van Kammen" <leonvankammen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redbean: init at 2.2
Date: Fri, 05 Jan 2024 09:48:29 +0000
Message-ID: <278907.patch.1c6c527cc85d@nixpkgs.nixlore.dev>
In-Reply-To: <278907@nixpkgs.nixlore.dev>
References: <278907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278907/commits/1c6c527cc85dcc2ba9cb42e381018175a4be36ae
X-GitHub-Login: coderofsalvation
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix     |  7 +++++++
 pkgs/by-name/re/redbean/package.nix | 31 +++++++++++++++++++++++++++++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/re/redbean/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 181cfd845f0a..9f6155a29e63 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3578,6 +3578,13 @@
     email = "jupiter@m.rdis.dev";
     name = "Scott Little";
   };
+  coderofsalvation = {
+    github = "coderofsalvation";
+    githubId = 180068;
+    email = "leonvankammen@gmail.com";
+    matrix = "@sqz:matrix.org";
+    name = "Leon van Kammen";
+  };
   codifryed = {
     email = "gb@guyboldon.com";
     name = "Guy Boldon";
diff --git a/pkgs/by-name/re/redbean/package.nix b/pkgs/by-name/re/redbean/package.nix
new file mode 100644
index 000000000000..7819d4ff8f36
--- /dev/null
+++ b/pkgs/by-name/re/redbean/package.nix
@@ -0,0 +1,31 @@
+{ stdenv, fetchurl, lib }:
+
+stdenv.mkDerivation rec {
+  pname = "redbean";
+  version = "2.2";
+
+  src = fetchurl {
+    url = "https://redbean.dev/redbean-${version}.com";
+    hash = "sha256-24/HzFp3A7fMuDCjZutp5yj8eJL9PswJPAidg3qluRs=";
+  };
+
+  dontUnpack = true;
+
+  dontBuild = true;
+
+  dontFixup = true; # essential, otherwise cosmopolitcan libc exec-header gets corrupted
+
+  installPhase = ''
+    install -D $src $out/bin/redbean.com
+  '';
+
+  meta = with lib; {
+    description = "A single-file distributable web server";
+    license = "free"; # https://github.com/jart/cosmopolitan/blob/master/LICENSE + indirectly uses MIT, BSD-2, BSD-3, zlib
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    homepage = "https://redbean.dev";
+    maintainers = with maintainers; [ coderofsalvation ];
+    platforms = [ "i686-linux" "x86_64-linux" "x86_64-windows" "i686-windows" "x86_64-darwin" ];
+  };
+}
+
