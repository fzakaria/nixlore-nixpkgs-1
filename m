From: "ahydronous" <57762816+ahydronous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] brlaser: switch to same more-maintained upstream as Fedora
Date: Wed, 18 Sep 2024 13:29:16 +0000
Message-ID: <342800.patch.688fdd87ed81@nixpkgs.nixlore.dev>
In-Reply-To: <342800@nixpkgs.nixlore.dev>
References: <342800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342800/commits/688fdd87ed81b670fc8b9eca61976766c451757e
X-GitHub-Login: ahydronous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

brlaser: Fedora switched to a more-maintained upstream fork because it supports more printers.

See: https://packages.fedoraproject.org/pkgs/printer-driver-brlaser/printer-driver-brlaser/index.html
and
https://github.com/pdewacht/brlaser/pull/92

brlaser: switch to same more-maintained upstream as Fedora

Fedora switched to a more-maintained upstream fork because it supports more printers.

See: https://packages.fedoraproject.org/pkgs/printer-driver-brlaser/printer-driver-brlaser/index.html
and
https://github.com/pdewacht/brlaser/pull/92
---
 pkgs/misc/cups/drivers/brlaser/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/misc/cups/drivers/brlaser/default.nix b/pkgs/misc/cups/drivers/brlaser/default.nix
index c0f4e1854379..55b3c0eef9bc 100644
--- a/pkgs/misc/cups/drivers/brlaser/default.nix
+++ b/pkgs/misc/cups/drivers/brlaser/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "brlaser";
-  version = "6-unstable-2023-02-30";
+  version = "6.2.6";
 
   src = fetchFromGitHub {
-    owner = "pdewacht";
+    owner = "Owl-Maintain";
     repo = "brlaser";
-    rev = "2a49e3287c70c254e7e3ac9dabe9d6a07218c3fa";
-    sha256 = "sha256-1fvO9F7ifbYQHAy54mOx052XutfKXSK6iT/zj4Mhbww=";
+    rev = "0ee2128e220ab111c74205081e51020ad3d895e6";
+    sha256 = "sha256-+W84s3Nulj0kz2h1WE7/QGysVylKkN/xNqcNvrQz6D8=";
   };
 
   nativeBuildInputs = [ cmake ];
@@ -55,7 +55,7 @@ stdenv.mkDerivation rec {
            Brother MFC-L2710DW
            Lenovo M7605D
       '';
-    homepage = "https://github.com/pdewacht/brlaser";
+    homepage = "https://github.com/Owl-Maintain/brlaser";
     license = licenses.gpl2Plus;
     platforms = platforms.linux;
     maintainers = with maintainers; [ StijnDW ];
