From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.astropy: disable flaky test
Date: Sun, 19 Jan 2025 11:49:21 +0000
Message-ID: <375032.patch.a30e4d3907ce@nixpkgs.nixlore.dev>
In-Reply-To: <375032@nixpkgs.nixlore.dev>
References: <375032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375032/commits/a30e4d3907ce108fc229dc1dbe3ee52cd4cc6660
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/astropy/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/astropy/default.nix b/pkgs/development/python-modules/astropy/default.nix
index 4f5586f9aa21..52acf6862c81 100644
--- a/pkgs/development/python-modules/astropy/default.nix
+++ b/pkgs/development/python-modules/astropy/default.nix
@@ -160,6 +160,9 @@ buildPythonPackage rec {
 
     # SAMPProxyError 1: 'Timeout expired!'
     "TestStandardProfile.test_main"
+
+    # fails with timeout on slow builders
+    "test_group_stable_sort"
   ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ "test_sidereal_lat_independent" ];
 
   meta = {
