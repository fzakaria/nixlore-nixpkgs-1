From: "Matthieu Baechler" <matthieu@baechler-craftsmanship.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] ps-printer-app: init at unstable-2022-12-08
Date: Fri, 30 Aug 2024 10:20:22 +0000
Message-ID: <338374.patch.c1dfd135c098@nixpkgs.nixlore.dev>
In-Reply-To: <338374@nixpkgs.nixlore.dev>
References: <338374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338374/commits/c1dfd135c0985014fb5f6ed7252548ce353c8c84
X-GitHub-Login: mbaechler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/ps-printer-app/package.nix | 50 ++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/ps/ps-printer-app/package.nix

diff --git a/pkgs/by-name/ps/ps-printer-app/package.nix b/pkgs/by-name/ps/ps-printer-app/package.nix
new file mode 100644
index 000000000000..06a5a7fe51f0
--- /dev/null
+++ b/pkgs/by-name/ps/ps-printer-app/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  callPackage,
+  cups,
+  libcupsfilters,
+  libppd,
+  pappl-retrofit,
+  pkg-config,
+  pappl,
+  systemd,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "ps-printer-app";
+  version = "0-unstable-2022-12-08";
+
+  src = fetchFromGitHub {
+    owner = "OpenPrinting";
+    repo = "ps-printer-app";
+    rev = "4a54b0fca81209820a2e6cd9de21d36d9af5b8d9";
+    hash = "sha256-WYie9oXWWJJnV2hgG5+76iWYOfDnIRjYE6uYdRQMGYg=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    cups
+    pappl
+    pappl-retrofit
+    libppd
+    libcupsfilters
+    systemd
+  ];
+
+  installFlags = [
+    "prefix=${placeholder "out"}"
+    "localstatedir=state"
+    "unitdir=${placeholder "out"}/lib/systemd/system"
+  ];
+
+  meta = with lib; {
+    description = "PostScript Printer Application";
+    homepage = "https://github.com/OpenPrinting/ps-printer-app";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ tmarkus ];
+    platforms = platforms.unix;
+  };
+}
