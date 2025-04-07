From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] libselinux: fix python output
Date: Mon, 07 Apr 2025 04:39:37 +0000
Message-ID: <396725.patch.b87775e24d33@nixpkgs.nixlore.dev>
In-Reply-To: <396725@nixpkgs.nixlore.dev>
References: <396725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396725/commits/b87775e24d3382bfd55ec8784c96b47c0bafa62a
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libselinux/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/li/libselinux/package.nix b/pkgs/by-name/li/libselinux/package.nix
index e252773cf5a4..45eb612e203e 100644
--- a/pkgs/by-name/li/libselinux/package.nix
+++ b/pkgs/by-name/li/libselinux/package.nix
@@ -121,6 +121,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   installTargets = [ "install" ] ++ lib.optional enablePython "install-pywrap";
 
+  preFixup = lib.optionalString enablePython ''
+    mv $out/${python3.sitePackages}/selinux/* $py/${python3.sitePackages}/selinux/
+    rm -rf $out/lib/python*
+  '';
+
   meta = removeAttrs libsepol.meta [ "outputsToInstall" ] // {
     description = "SELinux core library";
   };
