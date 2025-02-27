From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.distrax: disable flaky test
Date: Thu, 27 Feb 2025 16:13:15 +0000
Message-ID: <385584.patch.936174353d40@nixpkgs.nixlore.dev>
In-Reply-To: <385584@nixpkgs.nixlore.dev>
References: <385584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385584/commits/936174353d40641394ed06576fd3b7580a9f49c9
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/distrax/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/distrax/default.nix b/pkgs/development/python-modules/distrax/default.nix
index ab3ffdad7558..c01584c3ab4e 100644
--- a/pkgs/development/python-modules/distrax/default.nix
+++ b/pkgs/development/python-modules/distrax/default.nix
@@ -39,6 +39,9 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "distrax" ];
 
   disabledTests = [
+    # Flaky: AssertionError: 1 not less than 0.7000000000000001
+    "test_von_mises_sample_uniform_ks_test"
+
     # NotImplementedError: Primitive 'square' does not have a registered inverse.
     "test_against_tfp_bijectors_square"
     "test_log_dets_square__with_device"
