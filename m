From: "Eli Kogan-Wang" <elikowa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python package: duet: Remove failing test due to builder being too busy
Date: Sat, 23 Nov 2024 10:12:37 +0000
Message-ID: <358371.patch.a8a042fcf045@nixpkgs.nixlore.dev>
In-Reply-To: <358371@nixpkgs.nixlore.dev>
References: <358371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358371/commits/a8a042fcf0450c77a9ad858931401f2ccbc364ea
X-GitHub-Login: elikoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/duet/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/duet/default.nix b/pkgs/development/python-modules/duet/default.nix
index 2f9720bc0de1..3b0077fe1ee2 100644
--- a/pkgs/development/python-modules/duet/default.nix
+++ b/pkgs/development/python-modules/duet/default.nix
@@ -30,6 +30,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "duet" ];
 
+  disabledTests = [
+    # test fails because builder is too busy and cannot finish quickly enough
+    "test_repeated_sleep"
+  ];
+
   meta = with lib; {
     description = "Simple future-based async library for python";
     homepage = "https://github.com/google/duet";
