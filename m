From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] libetonyek: init at 0.1.10
Date: Sun, 19 May 2024 22:11:10 +0000
Message-ID: <312998.patch.da4abb904acc@nixpkgs.nixlore.dev>
In-Reply-To: <312998@nixpkgs.nixlore.dev>
References: <312998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312998/commits/da4abb904acc2e90be93fee7d08c8fe5c7e66606
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libetonyek/package.nix | 54 ++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/li/libetonyek/package.nix

diff --git a/pkgs/by-name/li/libetonyek/package.nix b/pkgs/by-name/li/libetonyek/package.nix
new file mode 100644
index 000000000000..4d0811ace7ba
--- /dev/null
+++ b/pkgs/by-name/li/libetonyek/package.nix
@@ -0,0 +1,54 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, autoreconfHook
+, pkg-config
+# fails on older Boost due to https://github.com/boostorg/phoenix/issues/111
+, boost184
+, cppunit
+, glm
+, gperf
+, liblangtag
+, librevenge
+, libxml2
+, mdds
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libetonyek";
+  version = "0.1.10";
+
+  src = fetchFromGitHub {
+    owner = "LibreOffice";
+    repo = "libetonyek";
+    rev = "libetonyek-${version}";
+    hash = "sha256-wgyeQj1sY78sbbZT+NZuq9HEKB+ta7wwipbfN3JkyyU=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    boost184
+    cppunit
+    glm
+    gperf
+    liblangtag
+    librevenge
+    libxml2
+    mdds
+  ];
+
+  configureFlags = ["--with-mdds=2.1"];
+
+  meta = with lib; {
+    description = "A library and a set of tools for reading and converting Apple iWork documents (Keynote, Pages and Numbers).";
+    homepage = "https://github.com/LibreOffice/libetonyek";
+    changelog = "https://github.com/LibreOffice/libetonyek/blob/${src.rev}/NEWS";
+    license = licenses.mpl20;
+    maintainers = [ ];
+    platforms = platforms.all;
+  };
+}
