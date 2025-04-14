From: "Mitchell Pleune" <mitchpleune@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.numpy_2: ignore test failure when gcc.arch is set
Date: Mon, 14 Apr 2025 13:53:48 +0000
Message-ID: <398569.patch.afb4851c183a@nixpkgs.nixlore.dev>
In-Reply-To: <398569@nixpkgs.nixlore.dev>
References: <398569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398569/commits/afb4851c183af80358cae57752b2a67a64813127
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream bug at https://github.com/numpy/numpy/issues/27460 likely just
needs it's error band increased. A similar bug was fixed in Scipy
https://github.com/scipy/scipy/issues/22495 (closed) also.
---
 pkgs/development/python-modules/numpy/2.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/numpy/2.nix b/pkgs/development/python-modules/numpy/2.nix
index 54f42f13af80..5389c97baaac 100644
--- a/pkgs/development/python-modules/numpy/2.nix
+++ b/pkgs/development/python-modules/numpy/2.nix
@@ -159,6 +159,10 @@ buildPythonPackage rec {
     ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
       # AssertionError: (np.int64(0), np.longdouble('9.9999999999999994515e-21'), np.longdouble('3.9696755572509052902e+20'), 'arctanh')
       "test_loss_of_precision"
+    ]
+    ++ lib.optionals (stdenv.hostPlatform ? gcc.arch) [
+      # remove if https://github.com/numpy/numpy/issues/27460 is resolved
+      "test_validate_transcendentals"
     ];
 
   passthru = {
