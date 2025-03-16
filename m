From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pam_rundir: init at 1.0.0
Date: Sun, 16 Mar 2025 20:53:18 +0000
Message-ID: <390489.patch.0e356a824b9c@nixpkgs.nixlore.dev>
In-Reply-To: <390489@nixpkgs.nixlore.dev>
References: <390489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390489/commits/0e356a824b9c6e181fb6a2ec5e870d4474b55e90
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pam_rundir/package.nix | 41 ++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/pa/pam_rundir/package.nix

diff --git a/pkgs/by-name/pa/pam_rundir/package.nix b/pkgs/by-name/pa/pam_rundir/package.nix
new file mode 100644
index 000000000000..3b88ffcf2001
--- /dev/null
+++ b/pkgs/by-name/pa/pam_rundir/package.nix
@@ -0,0 +1,41 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  pam,
+}:
+stdenv.mkDerivation rec {
+  pname = "pam_rundir";
+  version = "1.0.0";
+
+  src = fetchurl {
+    url = "https://jjacky.com/pam_rundir/pam_rundir-${version}.tar.gz";
+    hash = "sha256-x3m2me0jd3o726h7f2ftOV/pV/PJYTj67kX4eie8wCA=";
+  };
+
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail /usr/share/man /share/man
+  '';
+
+  buildInputs = [
+    pam
+  ];
+
+  configureFlags = [
+    "--securedir=/lib/security"
+    "--with-parentdir=/run/user"
+  ];
+
+  installFlags = [
+    "DESTDIR=$(out)"
+  ];
+
+  meta = {
+    homepage = "http://jjacky.com/pam_rundir";
+    description = "Provide user runtime directory on Linux systems";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.unix;
+    maintainers = with lib; [ maintainers.aanderse ];
+  };
+}
