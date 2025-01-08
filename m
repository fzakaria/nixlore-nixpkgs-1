From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.numpyro: reduce number of pytest parallel workers to reduce RAM usage
Date: Wed, 08 Jan 2025 12:05:53 +0000
Message-ID: <372111.patch.548207baea88@nixpkgs.nixlore.dev>
In-Reply-To: <372111@nixpkgs.nixlore.dev>
References: <372111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372111/commits/548207baea8887016655ce973e32d4cd925c1275
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/numpyro/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/numpyro/default.nix b/pkgs/development/python-modules/numpyro/default.nix
index f1f409d813c1..89d0c2e0d18b 100644
--- a/pkgs/development/python-modules/numpyro/default.nix
+++ b/pkgs/development/python-modules/numpyro/default.nix
@@ -64,6 +64,9 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "numpyro" ];
 
   pytestFlagsArray = [
+    # Tests memory consumption grows significantly with the number of parallel processes (reaches ~200GB with 80 jobs)
+    "--maxprocesses=8"
+
     # A few tests fail with:
     # UserWarning: There are not enough devices to run parallel chains: expected 2 but got 1.
     # Chains will be drawn sequentially. If you are running MCMC in CPU, consider using `numpyro.set_host_device_count(2)` at the beginning of your program.
