From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.numpyro: disable failing test on darwin
Date: Wed, 18 Sep 2024 06:59:57 +0000
Message-ID: <342734.patch.33278de087b7@nixpkgs.nixlore.dev>
In-Reply-To: <342734@nixpkgs.nixlore.dev>
References: <342734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342734/commits/33278de087b75243bd6e7480bcd622a2c5279201
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/numpyro/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/numpyro/default.nix b/pkgs/development/python-modules/numpyro/default.nix
index 1df3800c4482..a1aed20a5268 100644
--- a/pkgs/development/python-modules/numpyro/default.nix
+++ b/pkgs/development/python-modules/numpyro/default.nix
@@ -104,6 +104,11 @@ buildPythonPackage rec {
     "test_modified_bessel_first_kind_vect"
     "test_periodic_gp_one_dim_model"
     "test_no_tracer_leak_at_lazy_property_sample"
+
+    # flaky on darwin
+    # TODO: uncomment at next release (0.15.4) as it has been fixed:
+    # https://github.com/pyro-ppl/numpyro/pull/1863
+    "test_change_point_x64"
   ];
 
   disabledTestPaths = [
