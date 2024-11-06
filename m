From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvdb: move boost to nativeBuildInputs
Date: Wed, 06 Nov 2024 15:22:32 +0000
Message-ID: <354034.patch.5b98e177f06b@nixpkgs.nixlore.dev>
In-Reply-To: <354034@nixpkgs.nixlore.dev>
References: <354034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354034/commits/5b98e177f06bdb2df2b03d3ef52f15d24e6cf36f
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/openvdb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/openvdb/default.nix b/pkgs/development/libraries/openvdb/default.nix
index 8b041692e1b5..f30700da864d 100644
--- a/pkgs/development/libraries/openvdb/default.nix
+++ b/pkgs/development/libraries/openvdb/default.nix
@@ -14,9 +14,9 @@ stdenv.mkDerivation rec
     sha256 = "sha256-S2uvzDCrTxAmvUMJr5PChcYTqhIHvRZbOfQLtUvzypI=";
   };
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [ boost cmake ];
 
-  buildInputs = [ boost tbb jemalloc c-blosc zlib ];
+  buildInputs = [ tbb jemalloc c-blosc zlib ];
 
   cmakeFlags = [ "-DOPENVDB_CORE_STATIC=OFF" "-DOPENVDB_BUILD_NANOVDB=ON"];
 
