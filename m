From: "alsvartr" <nazarov.pn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnsjit: init at 1.3.0
Date: Mon, 15 Jan 2024 08:35:35 +0000
Message-ID: <281087.patch.f55675fb07ed@nixpkgs.nixlore.dev>
In-Reply-To: <281087@nixpkgs.nixlore.dev>
References: <281087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281087/commits/f55675fb07edf0a5e59aaa8e6c115c4edd4edd48
X-GitHub-Login: alsvartr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix    |  6 +++++
 pkgs/by-name/dn/dnsjit/package.nix | 39 ++++++++++++++++++++++++++++++
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/dn/dnsjit/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 724df7ffa3b5..d0c2aa1e9aa4 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -938,6 +938,12 @@
       fingerprint = "DF68 C500 4024 23CC F9C5  E6CA 3D17 C832 4696 FE70";
     }];
   };
+  alsvartr = {
+    email = "nazarov.pn@gmail.com";
+    github = "alsvartr";
+    githubId = 205880;
+    name = "Pavel Nazarov";
+  };
   alternateved = {
     email = "alternateved@pm.me";
     github = "alternateved";
diff --git a/pkgs/by-name/dn/dnsjit/package.nix b/pkgs/by-name/dn/dnsjit/package.nix
new file mode 100644
index 000000000000..2e534f428191
--- /dev/null
+++ b/pkgs/by-name/dn/dnsjit/package.nix
@@ -0,0 +1,39 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, pkg-config
+, makeWrapper
+, autoreconfHook
+, autoconf
+, automake
+, libpcap
+, luajit
+, lmdb
+, libck
+, gnutls
+, lz4
+}:
+
+stdenv.mkDerivation rec {
+  pname = "dnsjit";
+  version = "1.3.0";
+
+  src = fetchFromGitHub {
+    owner = "DNS-OARC";
+    repo = "dnsjit";
+    rev = "03719c6538a019a9b3c857f0ff9d031208160027";
+    sha256 = "sha256-NaJqrPWeTeCSnPGJUXn7vIGRRWwztxfbEI6Wb+q4/hc=";
+  };
+
+  nativeBuildInputs = [ pkg-config autoreconfHook libpcap luajit lmdb libck gnutls lz4 ];
+
+  doCheck = true;
+
+  meta = with lib; {
+    description = "Engine for capturing, parsing and replaying DNS";
+    homepage = "https://www.dns-oarc.net/tools/dnsjit";
+    license = licenses.gpl3;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ alsvartr ];
+  };
+}
