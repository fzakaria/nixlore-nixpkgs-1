From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.h5py-mpi: fix build by loosening mpi4py version
Date: Wed, 19 Feb 2025 09:25:13 +0000
Message-ID: <383285.patch.b3f8cb9af054@nixpkgs.nixlore.dev>
In-Reply-To: <383285@nixpkgs.nixlore.dev>
References: <383285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383285/commits/b3f8cb9af054f4c751c5e38a6036b321726a28b3
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/h5py/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/h5py/default.nix b/pkgs/development/python-modules/h5py/default.nix
index a7965b4acc35..192fe6d7158b 100644
--- a/pkgs/development/python-modules/h5py/default.nix
+++ b/pkgs/development/python-modules/h5py/default.nix
@@ -41,6 +41,7 @@ buildPythonPackage rec {
     substituteInPlace pyproject.toml \
       --replace-fail "numpy >=2.0.0, <3" "numpy"
     substituteInPlace setup.py \
+      --replace-fail "mpi4py ==3.1.4" "mpi4py" \
       --replace-fail "mpi4py ==4.0.1" "mpi4py" \
       --replace-fail "mpi4py ==3.1.6" "mpi4py"
   '';
