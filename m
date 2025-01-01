From: "Jacob Vallejo" <jake@jahkeup.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swtpm: 0.9.0 -> 0.10.0
Date: Wed, 01 Jan 2025 00:57:12 +0000
Message-ID: <369818.patch.7e31d112dc42@nixpkgs.nixlore.dev>
In-Reply-To: <369818@nixpkgs.nixlore.dev>
References: <369818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369818/commits/7e31d112dc42d8d87cff0824b25347d9240130ac
X-GitHub-Login: jahkeup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Jacob Vallejo <jake@jahkeup.com>
---
 pkgs/by-name/sw/swtpm/package.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/sw/swtpm/package.nix b/pkgs/by-name/sw/swtpm/package.nix
index e2a4ac7b6296..55b82abe0335 100644
--- a/pkgs/by-name/sw/swtpm/package.nix
+++ b/pkgs/by-name/sw/swtpm/package.nix
@@ -26,25 +26,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "swtpm";
-  version = "0.9.0";
+  version = "0.10.0";
 
   src = fetchFromGitHub {
     owner = "stefanberger";
     repo = "swtpm";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-IeFrS67qStklaTgM0d3F8Xt8upm2kEawT0ZPFD7JKnk=";
+    hash = "sha256-ZEpThaLgieTTBJ9Rouklepq6Bvo/h+2sbabNOo++fc0=";
   };
 
-  patches = [
-    # Enable 64-bit file API on 32-bit systems:
-    #   https://github.com/stefanberger/swtpm/pull/941
-    (fetchpatch {
-      name = "64-bit-file-api.patch";
-      url = "https://github.com/stefanberger/swtpm/commit/599e2436d4f603ef7c83fad11d76b5546efabefc.patch";
-      hash = "sha256-cS/BByOJeNNevQ1B3Ij1kykJwixVwGoikowx7j9gRmA=";
-    })
-  ];
-
   nativeBuildInputs = [
     pkg-config
     unixtools.netstat
