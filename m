From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdm: Fix screen reader on greeter
Date: Mon, 19 May 2025 23:47:19 +0000
Message-ID: <408898.patch.a99fbeb0d55d@nixpkgs.nixlore.dev>
In-Reply-To: <408898@nixpkgs.nixlore.dev>
References: <408898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408898/commits/a99fbeb0d55dba1a890c9f4fa1694499ea0405cf
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason, the greeter is unable to pick up orca from PATH
so `TryExec` will fail. As a result, screen reader does not work
on the login screen.

It would be nicer to adjust the environment variable
propagation/filtering so that people allergic to “bloat”
can still disable installing orca but I currently
do not have time to debug that.
---
 pkgs/by-name/gd/gdm/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/gd/gdm/package.nix b/pkgs/by-name/gd/gdm/package.nix
index 99967c83fd4d..4031aa99f892 100644
--- a/pkgs/by-name/gd/gdm/package.nix
+++ b/pkgs/by-name/gd/gdm/package.nix
@@ -18,6 +18,7 @@
   systemd,
   dconf,
   gtk3,
+  orca,
   pam,
   libgudev,
   libselinux,
@@ -164,6 +165,10 @@ stdenv.mkDerivation (finalAttrs: {
 
     # We are setting DESTDIR so the post-install script does not compile the schemas.
     glib-compile-schemas "$out/share/glib-2.0/schemas"
+
+    # Fix finding orca by the greeter.
+    substituteInPlace "$out/share/gdm/greeter/autostart/orca-autostart.desktop" \
+      --replace-fail "Exec=orca" "Exec=${lib.getExe orca}"
   '';
 
   env = {
