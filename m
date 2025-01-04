From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] python312Packages.keras: disable float64 test on darwin
Date: Sat, 04 Jan 2025 00:28:18 +0000
Message-ID: <370761.patch.325c094e12a5@nixpkgs.nixlore.dev>
In-Reply-To: <370761@nixpkgs.nixlore.dev>
References: <370761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370761/commits/325c094e12a59172fecf499d530e92df09614f08
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/keras/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/keras/default.nix b/pkgs/development/python-modules/keras/default.nix
index f35ff2252362..87f241d3b2ab 100644
--- a/pkgs/development/python-modules/keras/default.nix
+++ b/pkgs/development/python-modules/keras/default.nix
@@ -92,6 +92,8 @@ buildPythonPackage rec {
       "test_min_max_norm"
     ]
     ++ lib.optionals stdenv.isDarwin [
+      # TypeError: Cannot convert a MPS Tensor to float64 dtype as the MPS framework doesn't support float64. Please use float32 instead.
+      "test_dynamic_backend_torch"
       # AttributeError: module 'numpy' has no attribute 'float128'. Did you mean: 'float16'?
       "test_spectrogram_error"
     ];
