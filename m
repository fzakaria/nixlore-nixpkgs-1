From: "annalee" <168274788+annaleeleaves@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbabel2: -std=c++14 for code from 2016
Date: Tue, 14 May 2024 11:32:50 +0000
Message-ID: <311636.patch.9579db6b02db@nixpkgs.nixlore.dev>
In-Reply-To: <311636@nixpkgs.nixlore.dev>
References: <311636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311636/commits/9579db6b02db1cc89083d2feee123b003a34bda3
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix clang build due to usage of `std::binary_function`
---
 pkgs/development/libraries/openbabel/2.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/openbabel/2.nix b/pkgs/development/libraries/openbabel/2.nix
index 0cc752d993fb..b69efd866467 100644
--- a/pkgs/development/libraries/openbabel/2.nix
+++ b/pkgs/development/libraries/openbabel/2.nix
@@ -25,6 +25,8 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ zlib libxml2 eigen python3 cairo pcre ];
 
+  cmakeFlags = [ "-DCMAKE_CXX_STANDARD=14" ];
+
   nativeBuildInputs = [ cmake pkg-config ];
 
   meta = with lib; {
