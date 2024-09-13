From: "Scott Edlund" <sedlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tzdata: use single tzdb archive src
Date: Fri, 13 Sep 2024 22:12:09 +0000
Message-ID: <341678.patch.08905c024641@nixpkgs.nixlore.dev>
In-Reply-To: <341678@nixpkgs.nixlore.dev>
References: <341678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341678/commits/08905c0246418712afbeafa67b87465d9bb0df6d
X-GitHub-Login: sedlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/misc/tzdata/default.nix | 16 ++++------------
 1 file changed, 4 insertions(+), 12 deletions(-)

diff --git a/pkgs/data/misc/tzdata/default.nix b/pkgs/data/misc/tzdata/default.nix
index 522b2da68ca5..0cd4475c5b34 100644
--- a/pkgs/data/misc/tzdata/default.nix
+++ b/pkgs/data/misc/tzdata/default.nix
@@ -4,18 +4,10 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "tzdata";
   version = "2024a";
 
-  srcs = [
-    (fetchurl {
-      url = "https://data.iana.org/time-zones/releases/tzdata${finalAttrs.version}.tar.gz";
-      hash = "sha256-DQQ0RZrL0gWaeo2h8zBKhKhlkfbtacYkj/+lArbt/+M=";
-    })
-    (fetchurl {
-      url = "https://data.iana.org/time-zones/releases/tzcode${finalAttrs.version}.tar.gz";
-      hash = "sha256-gAcolK3/WkWPHRQ+FuTKHYsqEiycU5naSCy2jLpqH/g=";
-    })
-  ];
-
-  sourceRoot = ".";
+  src = (fetchurl {
+    url = "https://data.iana.org/time-zones/releases/tzdb-${finalAttrs.version}.tar.lz";
+    hash = "sha256-URr2tGf0Cx7JrDaE0XAXk69HDz4p3fuXuCvkOOhgGno=";
+  });
 
   patches = lib.optionals stdenv.hostPlatform.isWindows [
     ./0001-Add-exe-extension-for-MS-Windows-binaries.patch
