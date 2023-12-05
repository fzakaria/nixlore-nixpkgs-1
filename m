From: "3JlOy_PYCCKUI" <3jl0y_pycckui@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] https-dns-proxy: unstable-2022-05-05 -> 0-unstable-2024-11-18
Date: Tue, 05 Dec 2023 20:40:12 +0000
Message-ID: <272343.patch.94368ed5a50e@nixpkgs.nixlore.dev>
In-Reply-To: <272343@nixpkgs.nixlore.dev>
References: <272343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272343/commits/94368ed5a50e9f3d778ecc1bc68b9fb6e259a706
X-GitHub-Login: 3JlOy-PYCCKUi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/https-dns-proxy/package.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ht/https-dns-proxy/package.nix b/pkgs/by-name/ht/https-dns-proxy/package.nix
index e4fc762bd82d..a37168689b58 100644
--- a/pkgs/by-name/ht/https-dns-proxy/package.nix
+++ b/pkgs/by-name/ht/https-dns-proxy/package.nix
@@ -5,26 +5,23 @@
   cmake,
   gtest,
   c-ares,
-  curl,
+  curlHTTP3,
   libev,
 }:
 
 let
-  # https-dns-proxy supports HTTP3 if curl has support, but as of 2022-08 curl doesn't work with that enabled
-  # curl' = (curl.override { http3Support = true; });
-  curl' = curl;
-
+  curl' = curlHTTP3;
 in
 stdenv.mkDerivation rec {
   pname = "https-dns-proxy";
   # there are no stable releases (yet?)
-  version = "unstable-2022-05-05";
+  version = "0-unstable-2024-11-18";
 
   src = fetchFromGitHub {
     owner = "aarond10";
     repo = "https_dns_proxy";
-    rev = "d310a378795790350703673388821558163944de";
-    hash = "sha256-On4SKUeltPhzM/x+K9aKciKBw5lmVySxnmLi2tnKr3Y=";
+    rev = "484bd153bb85a51df1c5bede1b091be76537e0a7";
+    hash = "sha256-T4l3kQ2hPgmyKE7xzlkDDUD6AQi8dQPJQnw8NhUUhDY=";
   };
 
   postPatch = ''
