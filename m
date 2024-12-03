From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python312Packages.eliot: disable failing tests
Date: Tue, 03 Dec 2024 23:49:50 +0000
Message-ID: <361602.patch.434bed5e1590@nixpkgs.nixlore.dev>
In-Reply-To: <361602@nixpkgs.nixlore.dev>
References: <361602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361602/commits/434bed5e15909369ce8a5f5b4d52cdebfb932094
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/eliot/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/eliot/default.nix b/pkgs/development/python-modules/eliot/default.nix
index fedbca7e913b..0904882f0d3e 100644
--- a/pkgs/development/python-modules/eliot/default.nix
+++ b/pkgs/development/python-modules/eliot/default.nix
@@ -65,6 +65,14 @@ buildPythonPackage rec {
     export PATH=$out/bin:$PATH
   '';
 
+  disabledTests = [
+    # Fails since dask's bump to 2024.12.2
+    # Reported upstream: https://github.com/itamarst/eliot/issues/507
+    "test_compute_logging"
+    "test_future"
+    "test_persist_logging"
+  ];
+
   meta = {
     homepage = "https://eliot.readthedocs.io";
     description = "Logging library that tells you why it happened";
