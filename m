From: "vaavaav" <the.jprp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openpace: init at 1.1.3
Date: Sun, 02 Mar 2025 02:24:08 +0000
Message-ID: <386287.patch.ab5a7b551861@nixpkgs.nixlore.dev>
In-Reply-To: <386287@nixpkgs.nixlore.dev>
References: <386287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386287/commits/ab5a7b5518610b873202450a033c5839417fb49b
X-GitHub-Login: vaavaav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add OpenPACE, a cryptographic library for EAC version 2.
- Contrary to the official documentation, the --enable-openssl-install flag is not used, as it does not follow Nix standards and was removed in later commits.
- Uses OpenSSL 3.x for compatibility.
---
 pkgs/by-name/op/openpace/package.nix | 50 ++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/op/openpace/package.nix

diff --git a/pkgs/by-name/op/openpace/package.nix b/pkgs/by-name/op/openpace/package.nix
new file mode 100644
index 000000000000..535a73c84d64
--- /dev/null
+++ b/pkgs/by-name/op/openpace/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  pkg-config,
+  help2man,
+  gengetopt,
+  openssl,
+  nix-update-script,
+}:
+stdenv.mkDerivation rec {
+  pname = "openpace";
+  version = "1.1.3";
+
+  src = fetchFromGitHub {
+    owner = "frankmorgner";
+    repo = "openpace";
+    tag = version;
+    hash = "sha256-KsgCTHvbqxNOcf9HWgXGxagpIjHEcQ5Kryjq71F8XRk=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    help2man
+    gengetopt
+  ];
+
+  buildInputs = [ openssl ];
+
+  preConfigure = ''
+    autoreconf --verbose --install
+  '';
+
+  preFixup = ''
+    rm $out/bin/example
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Cryptographic library for EAC version 2";
+    homepage = "https://github.com/frankmorgner/openpace";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ vaavaav ];
+    broken = !stdenv.buildPlatform.canExecute stdenv.hostPlatform; # help2man
+  };
+}
