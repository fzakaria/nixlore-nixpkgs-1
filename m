From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] cups-local: init at 0-unstable-2024-05-22
Date: Wed, 22 May 2024 17:58:34 +0000
Message-ID: <313745.patch.88dc0b5e62fe@nixpkgs.nixlore.dev>
In-Reply-To: <313745@nixpkgs.nixlore.dev>
References: <313745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313745/commits/88dc0b5e62fe6d441576b554a401d8d7daa77f82
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cups-local/package.nix | 69 ++++++++++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 pkgs/by-name/cu/cups-local/package.nix

diff --git a/pkgs/by-name/cu/cups-local/package.nix b/pkgs/by-name/cu/cups-local/package.nix
new file mode 100644
index 000000000000..ef80b7ac4b1c
--- /dev/null
+++ b/pkgs/by-name/cu/cups-local/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  dbus,
+  glibc,
+  libcups3,
+  pappl2,
+  pkg-config,
+  systemd,
+  nix-update-script,
+  enableDbus ? true,
+  enableSystemd ? true,
+}:
+let
+  dbusOnDarwinWarning = lib.warnIf (
+    enableDbus && stdenv.isDarwin
+  ) "DBus is not supported on Darwin. Disabling.";
+  systemdWithoutDbusWarning = lib.warnIf (
+    enableSystemd && !enableDbus
+  ) "Systemd support requires D-Bus. Disabling.";
+
+  useDbus = enableDbus && !stdenv.isDarwin;
+  useSystemd = enableSystemd && useDbus;
+in
+stdenv.mkDerivation {
+  pname = "cups-local";
+  version = "0-unstable-2024-05-22";
+
+  src = fetchFromGitHub {
+    owner = "OpenPrinting";
+    repo = "cups-local";
+    rev = "90c8047bc7f6025d00403ae07a5d75599c8a0cd5";
+    hash = "sha256-mnU7LfRIdAY7veAtQPS+k+bD8rkxqFds4FAN4xtF2lQ=";
+  };
+
+  strictDeps = true;
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    glibc
+    libcups3
+    pappl2
+  ] ++ lib.optional useDbus dbus ++ lib.optional useSystemd systemd;
+
+  configureFlags =
+    [
+      "--localstatedir=/var"
+      "--sysconfdir=/etc"
+      "--datadir=${placeholder "out"}/share"
+      "--localedir=${placeholder "out"}/share/locale"
+    ]
+    ++ lib.optional (!useDbus) "--disable-dbus"
+    ++ lib.optional useDbus "--with-dbusdir=${placeholder "out"}/share/dbus-1"
+    ++ lib.optional useSystemd "--with-systemddir=${placeholder "out"}/lib/systemd/system";
+
+  makeFlags = [
+    "LDFLAGS=-lm" # TODO: Upstream should be setting this, not us
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "The Common UNIX Printing System (CUPS) library";
+    homepage = "https://openprinting.github.io/cups/cups3.html";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ pandapip1 ];
+  };
+}
