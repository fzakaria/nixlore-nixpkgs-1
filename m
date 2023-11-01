From: "James Fargher" <proglottis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] par2cmdline-turbo: init at 1.1.1
Date: Wed, 01 Nov 2023 01:10:16 +0000
Message-ID: <264706.patch.e089fddcabef@nixpkgs.nixlore.dev>
In-Reply-To: <264706@nixpkgs.nixlore.dev>
References: <264706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264706/commits/e089fddcabef80656a8d57bdfa419e1dd5abc41d
X-GitHub-Login: proglottis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a fork of par2cmdline that adds performance improvements. This
package can be used with sabnzbd to improve verification and repair
performance.

https://sabnzbd.org/wiki/installation/par2cmdline-turbo
---
 pkgs/by-name/pa/par2cmdline-turbo/package.nix | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/pa/par2cmdline-turbo/package.nix

diff --git a/pkgs/by-name/pa/par2cmdline-turbo/package.nix b/pkgs/by-name/pa/par2cmdline-turbo/package.nix
new file mode 100644
index 000000000000..c5f2bbde63f5
--- /dev/null
+++ b/pkgs/by-name/pa/par2cmdline-turbo/package.nix
@@ -0,0 +1,25 @@
+{ lib, stdenv, fetchFromGitHub, autoreconfHook }:
+
+stdenv.mkDerivation rec {
+  pname = "par2cmdline-turbo";
+  version = "1.1.1";
+
+  src = fetchFromGitHub {
+    owner = "animetosho";
+    repo = "par2cmdline-turbo";
+    rev = "v${version}";
+    hash = "sha256-EJ6gBja5tPrfsfbqYs8pZDEPmJ6mCPfkUYOTTMFaKG8=";
+  };
+
+  nativeBuildInputs = [ autoreconfHook ];
+  enableParallelBuilding = true;
+
+  meta = with lib; {
+    homepage = "https://github.com/animetosho/par2cmdline-turbo";
+    description = "par2cmdline × ParPar: speed focused par2cmdline fork";
+    license = licenses.gpl2Plus;
+    maintainers = [ maintainers.proglottis ];
+    platforms = platforms.all;
+    mainProgram = "par2";
+  };
+}
