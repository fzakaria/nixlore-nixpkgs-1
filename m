From: "Matias Zwinger" <matias.zwinger@csc.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mmg: init at 5.7.3-unstable-2024-05-31
Date: Thu, 19 Dec 2024 08:28:55 +0000
Message-ID: <366461.patch.2ad28bcff3a8@nixpkgs.nixlore.dev>
In-Reply-To: <366461@nixpkgs.nixlore.dev>
References: <366461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366461/commits/2ad28bcff3a83e750e9bd9faf40403f3a5b21738
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e26c18db131d739d421832f69746a458fe204eea)
---
 pkgs/by-name/mm/mmg/package.nix | 43 +++++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/mm/mmg/package.nix

diff --git a/pkgs/by-name/mm/mmg/package.nix b/pkgs/by-name/mm/mmg/package.nix
new file mode 100644
index 000000000000..f9587f9670f5
--- /dev/null
+++ b/pkgs/by-name/mm/mmg/package.nix
@@ -0,0 +1,43 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  unstableGitUpdater,
+  cmake,
+  perl,
+}:
+stdenv.mkDerivation {
+  pname = "mmg";
+  version = "5.7.3-unstable-2024-05-31";
+
+  src = fetchFromGitHub {
+    owner = "MmgTools";
+    repo = "mmg";
+    rev = "5a73683f84fe422031921bef4ced8905d8b9eb7e";
+    hash = "sha256-8m4iDsJdjlzuXatfIIZCY8RgrEp4BQihhmQfytu8aaU=";
+  };
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  nativeBuildInputs = [
+    cmake
+    perl
+  ];
+
+  preConfigure = ''
+    patchShebangs ./
+  '';
+
+  cmakeFlags = [
+    "-DBUILD_SHARED_LIBS:BOOL=TRUE"
+    "-DMMG_INSTALL_PRIVATE_HEADERS=ON"
+  ];
+
+  meta = with lib; {
+    description = "Open source software for bidimensional and tridimensional remeshing";
+    homepage = "http://www.mmgtools.org/";
+    platforms = platforms.unix;
+    license = licenses.lgpl3Plus;
+    maintainers = with maintainers; [ mkez ];
+  };
+}
