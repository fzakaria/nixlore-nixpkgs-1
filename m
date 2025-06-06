From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rq: disable tests on x86_64-darwin
Date: Fri, 06 Jun 2025 09:09:22 +0000
Message-ID: <414468.patch.2960a92abf7f@nixpkgs.nixlore.dev>
In-Reply-To: <414468@nixpkgs.nixlore.dev>
References: <414468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414468/commits/2960a92abf7fe00e1edc9047819e2bce2940c7c3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rq/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/rq/default.nix b/pkgs/development/python-modules/rq/default.nix
index 80dffc4a3696..fb0a08f6af3c 100644
--- a/pkgs/development/python-modules/rq/default.nix
+++ b/pkgs/development/python-modules/rq/default.nix
@@ -57,6 +57,10 @@ buildPythonPackage rec {
     "test_suspend_worker_execution"
   ];
 
+  # Hangs forever:
+  # Could not connect to Valkey at /private/tmp/nix-build-python3.12-rq-2.3.3.drv-1/run/redis.sock: No such file or directory
+  doCheck = !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64);
+
   pythonImportsCheck = [ "rq" ];
 
   meta = {
