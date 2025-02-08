From: "euxane" <euxane.trangirard@euxane.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dovecot-fts-flatcurve: init at 1.0.5
Date: Sat, 08 Feb 2025 22:35:53 +0000
Message-ID: <380480.patch.20a503bcf00e@nixpkgs.nixlore.dev>
In-Reply-To: <380480@nixpkgs.nixlore.dev>
References: <380480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380480/commits/20a503bcf00ee09f58badc2fc88345369f849ab8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: this plugin will be integrated into Dovecot/core in 2.4.
In the meantime, it has to be used as a separate plugin for 2.3.

(cherry picked from commit 31c192438e32a38d9d9937cf93a0e4a9cee72cd5)
---
 .../do/dovecot-fts-flatcurve/package.nix      | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/do/dovecot-fts-flatcurve/package.nix

diff --git a/pkgs/by-name/do/dovecot-fts-flatcurve/package.nix b/pkgs/by-name/do/dovecot-fts-flatcurve/package.nix
new file mode 100644
index 000000000000..65dac4a74402
--- /dev/null
+++ b/pkgs/by-name/do/dovecot-fts-flatcurve/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  pkg-config,
+  dovecot,
+  xapian,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "dovecot-fts-flatcurve";
+  version = "1.0.5";
+
+  src = fetchFromGitHub {
+    owner = "slusarz";
+    repo = "dovecot-fts-flatcurve";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-96sR/pl0G0sSjh/YrXdgVgASJPhrL32xHCbBGrDxzoU=";
+  };
+
+  buildInputs = [
+    xapian
+  ];
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  configureFlags = [
+    "--with-dovecot=${dovecot}/lib/dovecot"
+    "--with-moduledir=$(out)/lib/dovecot"
+  ];
+
+  meta = with lib; {
+    homepage = "https://slusarz.github.io/dovecot-fts-flatcurve/";
+    description = "Dovecot FTS Flatcurve plugin (Xapian)";
+    license = licenses.lgpl21Only;
+    maintainers = with maintainers; [ euxane ];
+    platforms = platforms.unix;
+  };
+}
