From: "ghpzin" <ghpzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] as31: fix src and meta.homepage
Date: Thu, 03 Apr 2025 20:41:50 +0000
Message-ID: <395853.patch.e023c0d0b802@nixpkgs.nixlore.dev>
In-Reply-To: <395853@nixpkgs.nixlore.dev>
References: <395853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395853/commits/e023c0d0b8027cdd7857446f2a8ba8086af20d80
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- change `src` to debian mirror (hash did not change), because previous
url requires auth now:
```
nix-build -A as31.src --check
trying http://wiki.erazor-zone.de/_media/wiki:projects:linux:as31:as31-2.3.1.tar.gz
...
curl: (22) The requested URL returned error: 401
error: cannot download as31-2.3.1.tar.gz from any mirror
```

- change `meta.homepage` because previous url requires auth now:
```
curl "http://wiki.erazor-zone.de/wiki:projects:linux:as31" -v
...
< HTTP/1.1 401 Unauthorized
```
---
 pkgs/by-name/as/as31/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/as/as31/package.nix b/pkgs/by-name/as/as31/package.nix
index d2ba3b530cd1..765b1df7603e 100644
--- a/pkgs/by-name/as/as31/package.nix
+++ b/pkgs/by-name/as/as31/package.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
   version = "2.3.1";
 
   src = fetchurl {
-    url = "http://wiki.erazor-zone.de/_media/wiki:projects:linux:as31:${pname}-${version}.tar.gz";
+    url = "mirror://debian/pool/main/a/as31/${pname}_${version}.orig.tar.gz";
     name = "${pname}-${version}.tar.gz";
     hash = "sha256-zSEyWHFon5nyq717Mpmdv1XZ5Hz0e8ZABqsP8M83c1U=";
   };
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
   ];
 
   meta = with lib; {
-    homepage = "http://wiki.erazor-zone.de/wiki:projects:linux:as31";
+    homepage = "https://www.pjrc.com/tech/8051/tools/as31-doc.html";
     description = "8031/8051 assembler";
     mainProgram = "as31";
     license = licenses.gpl2Plus;
