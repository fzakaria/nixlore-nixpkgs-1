From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] hmat-oss: mark as broken on macOS
Date: Mon, 24 Mar 2025 10:35:04 +0000
Message-ID: <392675.patch.461f16d857a1@nixpkgs.nixlore.dev>
In-Reply-To: <392675@nixpkgs.nixlore.dev>
References: <392675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392675/commits/461f16d857a18ed1c857864c5d701bb08ba09f2c
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hm/hmat-oss/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/hm/hmat-oss/package.nix b/pkgs/by-name/hm/hmat-oss/package.nix
index f9b9e5e36a09..54a8caebe2d3 100644
--- a/pkgs/by-name/hm/hmat-oss/package.nix
+++ b/pkgs/by-name/hm/hmat-oss/package.nix
@@ -35,6 +35,12 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/jeromerobert/hmat-oss";
     license = licenses.gpl2;
     platforms = platforms.unix;
+    # Lapack linking erros on macOS:
+    # "_LAPACKE_cgeqrf", referenced from:
+    #  hmat::ScalarArray<std::__1::complex<float>>::qrDecomposition(hmat::ScalarArray<std::__1::complex<float>>*, int) in scalar_array.cpp.o
+    # "_LAPACKE_cgesdd", referenced from:
+    # int hmat::sddCall<std::__1::complex<float>>(char, int, int, std::__1::complex<float>*, int, hmat::Types<std::__1::complex<float>>::real*, std::__1::complex<float>*, int, std::__1::complex<float>*, int) in lapack_operations.cpp.o
+    broken = stdenv.hostPlatform.isDarwin;
     maintainers = with maintainers; [ gdinh ];
   };
 }
