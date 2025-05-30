From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] python3Packages.libipld: disable benchmarking
Date: Fri, 30 May 2025 17:27:30 +0000
Message-ID: <412425.patch.dc7c5e0b377e@nixpkgs.nixlore.dev>
In-Reply-To: <412425@nixpkgs.nixlore.dev>
References: <412425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412425/commits/dc7c5e0b377ec264e3484c65ab934207e80327e4
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/libipld/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/libipld/default.nix b/pkgs/development/python-modules/libipld/default.nix
index a4a478104737..aa3e40381c24 100644
--- a/pkgs/development/python-modules/libipld/default.nix
+++ b/pkgs/development/python-modules/libipld/default.nix
@@ -49,6 +49,8 @@ buildPythonPackage rec {
     pytest-xdist
   ];
 
+  pytestFlagsArray = [ "--benchmark-disable" ];
+
   disabledTests = [
     # touches network
     "test_decode_car"
