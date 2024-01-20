From: "Maxine Aubrey" <max@ine.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pam_lastlog2: init at 1.2.0
Date: Sat, 20 Jan 2024 13:40:38 +0000
Message-ID: <282337.patch.4ec22c7d6a3d@nixpkgs.nixlore.dev>
In-Reply-To: <282337@nixpkgs.nixlore.dev>
References: <282337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282337/commits/4ec22c7d6a3db5f273f520e0df2bb9c4c88437e6
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pam_lastlog2/package.nix | 63 ++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/pa/pam_lastlog2/package.nix

diff --git a/pkgs/by-name/pa/pam_lastlog2/package.nix b/pkgs/by-name/pa/pam_lastlog2/package.nix
new file mode 100644
index 000000000000..c618f82463e0
--- /dev/null
+++ b/pkgs/by-name/pa/pam_lastlog2/package.nix
@@ -0,0 +1,63 @@
+{ lib
+, nixosTests
+, stdenv
+, fetchFromGitHub
+, meson
+, ninja
+, pkg-config
+, pam
+, sqlite
+, libxslt
+, docbook5
+, docbook_xsl
+, docbook_xsl_ns
+, coreutils
+}:
+
+stdenv.mkDerivation rec {
+  pname = "pam_lastlog2";
+  version = "1.2.0";
+
+  src = fetchFromGitHub {
+    owner = "thkukuk";
+    repo = "lastlog2";
+    rev = "v${version}";
+    sha256 = "2qGRV5ihJAdg/pfKHSvR57iEAAw0r39FbTmS3w47kcs=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    pkg-config
+    ninja
+    libxslt
+    docbook5
+    docbook_xsl
+    docbook_xsl_ns
+  ];
+
+  buildInputs = [
+    pam
+    sqlite
+   ];
+
+  mesonFlags = [
+    "--prefix=${placeholder "out"}"
+    "-Drootprefix=${placeholder "out"}"
+    "-Dpamlibdir=${placeholder "out"}/lib/security"
+    "-Dman=true"
+  ];
+
+  postInstall = ''
+    substituteInPlace $out/lib/systemd/system/lastlog2-import.service \
+      --replace /usr/bin/lastlog2 $out/bin/lastlog2 \
+      --replace /usr/bin/mv ${coreutils}/bin/mv
+  '';
+
+  meta = with lib; {
+    description = "Y2038 safe version of lastlog";
+    homepage = "https://github.com/thkukuk/lastlog2";
+    changelog = "https://github.com/thkukuk/lastlog2/releases/tag/v${version}";
+    license = licenses.bsd2;
+    platforms = platforms.linux;
+  };
+}
