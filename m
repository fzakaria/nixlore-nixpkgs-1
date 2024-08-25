From: "Roland Coeurjoly" <rolandcoeurjoly@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arrow-cpp: substitute --replace with --replace-fail
Date: Sun, 25 Aug 2024 15:56:42 +0000
Message-ID: <337274.patch.492febe2ea7a@nixpkgs.nixlore.dev>
In-Reply-To: <337274@nixpkgs.nixlore.dev>
References: <337274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337274/commits/492febe2ea7a31e075998535443bfd1da1493880
X-GitHub-Login: RCoeurjoly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arrow-cpp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/arrow-cpp/package.nix b/pkgs/by-name/ar/arrow-cpp/package.nix
index 1abfe6f3b701..a1638c8f8bd9 100644
--- a/pkgs/by-name/ar/arrow-cpp/package.nix
+++ b/pkgs/by-name/ar/arrow-cpp/package.nix
@@ -171,7 +171,7 @@ stdenv.mkDerivation (finalAttrs: {
   preConfigure = ''
     patchShebangs build-support/
     substituteInPlace "src/arrow/vendored/datetime/tz.cpp" \
-      --replace 'discover_tz_dir();' '"${tzdata}/share/zoneinfo";'
+      --replace-fail 'discover_tz_dir();' '"${tzdata}/share/zoneinfo";'
   '';
 
   cmakeFlags =
