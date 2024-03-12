From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] python311Packages.astropy: disable flaky test
Date: Tue, 12 Mar 2024 23:40:43 +0000
Message-ID: <295458.patch.9db2f84f0a07@nixpkgs.nixlore.dev>
In-Reply-To: <295458@nixpkgs.nixlore.dev>
References: <295458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295458/commits/9db2f84f0a0712a2c6c51100bb1bf285ac9bf3b1
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/astropy/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/astropy/default.nix b/pkgs/development/python-modules/astropy/default.nix
index 29f451af3358..0ba44bc1d835 100644
--- a/pkgs/development/python-modules/astropy/default.nix
+++ b/pkgs/development/python-modules/astropy/default.nix
@@ -76,6 +76,9 @@ buildPythonPackage rec {
     # fail due to pytest>=8
     # https://github.com/astropy/astropy/issues/15960#issuecomment-1913654471
     "test_distortion_header"
+
+    # flaky
+    "test_timedelta_conversion"
   ];
 
   meta = {
