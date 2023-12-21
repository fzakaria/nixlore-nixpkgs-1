From: "Markus Kowalewski" <markus.kowalewski@fysik.su.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] prrte: init at 3.0.3
Date: Thu, 21 Dec 2023 10:03:02 +0000
Message-ID: <275796.patch.f36394c6164a@nixpkgs.nixlore.dev>
In-Reply-To: <275796@nixpkgs.nixlore.dev>
References: <275796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275796/commits/f36394c6164a71f72d3d98159b48ec5ba6861f16
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prrte/package.nix | 61 +++++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/pr/prrte/package.nix

diff --git a/pkgs/by-name/pr/prrte/package.nix b/pkgs/by-name/pr/prrte/package.nix
new file mode 100644
index 000000000000..8eec46bdb1c3
--- /dev/null
+++ b/pkgs/by-name/pr/prrte/package.nix
@@ -0,0 +1,61 @@
+{ lib
+, stdenv
+, removeReferencesTo
+, fetchFromGitHub
+, autoconf
+, automake
+, libtool
+, gitMinimal
+, perl
+, python3
+, flex
+, hwloc
+, libevent
+, zlib
+, pmix
+}:
+
+stdenv.mkDerivation rec {
+  pname = "prrte";
+  version = "3.0.5";
+
+  src = fetchFromGitHub {
+    owner = "openpmix";
+    repo = "prrte";
+    rev = "v${version}";
+    sha256 = "sha256-RDxd4veLGbN+T7xCDnNp2lbOM7mwKKD+SKdPmExr1C8=";
+    fetchSubmodules = true;
+  };
+
+  outputs = [ "out" "dev" ];
+
+  postPatch = ''
+    patchShebangs ./autogen.pl
+    patchShebangs ./config
+  '';
+
+  preConfigure = ''
+    ./autogen.pl
+  '';
+
+  postInstall = ''
+    moveToOutput "bin/prte_info" "''${!outputDev}"
+    moveToOutput "bin/pcc" "''${!outputDev}"
+
+    remove-references-to -t $dev $(readlink -f $out/lib/libprrte${stdenv.hostPlatform.extensions.library})
+  '';
+
+  nativeBuildInputs = [ removeReferencesTo perl python3 autoconf automake libtool flex gitMinimal ];
+
+  buildInputs = [ libevent hwloc zlib pmix ];
+
+  enableParallelBuilding = true;
+
+  meta = with lib; {
+    description = "PMIx Reference Runtime Environment";
+    homepage = "https://docs.prrte.org/";
+    license = licenses.bsd3;
+    maintainers = [ maintainers.markuskowa ];
+    platforms = platforms.linux;
+  };
+}
