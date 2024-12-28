From: "Michal Sojka" <michal.sojka@cvut.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] daemontools: fix build with gcc14
Date: Sat, 28 Dec 2024 22:23:10 +0000
Message-ID: <368939.patch.2e15d8029327@nixpkgs.nixlore.dev>
In-Reply-To: <368939@nixpkgs.nixlore.dev>
References: <368939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368939/commits/2e15d8029327004174d9a56a6a1a447f568e5840
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We apply the patch from Debian, which can be seen here:
https://salsa.debian.org/debian/daemontools/-/blob/af0077708b725300d7993b06dca9051e2dac48d9/debian/patches/0005-fix-ftbfs.patch

Before figuring out that Debian already has the patch, I prepared the
patch myself and ended up with basically the same changes.
---
 pkgs/by-name/da/daemontools/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/da/daemontools/package.nix b/pkgs/by-name/da/daemontools/package.nix
index 378910c80778..996ec6f904b2 100644
--- a/pkgs/by-name/da/daemontools/package.nix
+++ b/pkgs/by-name/da/daemontools/package.nix
@@ -22,7 +22,13 @@ stdenv.mkDerivation rec {
     sha256 = "07scvw88faxkscxi91031pjkpccql6wspk4yrlnsbrrb5c0kamd5";
   };
 
-  patches = [ ./fix-nix-usernamespace-build.patch ];
+  patches = [
+    (fetchurl {
+      url = "https://salsa.debian.org/debian/daemontools/-/raw/1844f0e704ab66844da14354a16ea068eba0403f/debian/patches/0005-fix-ftbfs.patch";
+      hash = "sha256-Q7t0kwajjTW2Ms5m44E4spBwHi5Xi6Y39FQVsawr8LA=";
+    })
+    ./fix-nix-usernamespace-build.patch
+  ];
 
   outputs = [
     "out"
