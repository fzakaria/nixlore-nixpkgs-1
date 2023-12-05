From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] werkzeug: mark broken (download is 404)
Date: Tue, 05 Dec 2023 05:51:30 +0000
Message-ID: <272194.patch.74564095de15@nixpkgs.nixlore.dev>
In-Reply-To: <272194@nixpkgs.nixlore.dev>
References: <272194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272194/commits/74564095de15809684d946ad6e5638b266d10ee4
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/werkzeug/default.nix | 1 +
 pkgs/top-level/release.nix                           | 3 ++-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/werkzeug/default.nix b/pkgs/development/python-modules/werkzeug/default.nix
index db045e77c52f..a5ce9dc8b048 100644
--- a/pkgs/development/python-modules/werkzeug/default.nix
+++ b/pkgs/development/python-modules/werkzeug/default.nix
@@ -78,5 +78,6 @@ buildPythonPackage rec {
     '';
     license = licenses.bsd3;
     maintainers = with maintainers; [ ];
+    broken = true;  # download returns 404
   };
 }
diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index 9b5c60141520..988f923a6dd3 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -62,7 +62,8 @@ let
           meta.description = "Release-critical builds for the Nixpkgs darwin channel";
           constituents =
             [ jobs.tarball
-              jobs.cabal2nix.x86_64-darwin
+              # broken due to "werkzeug"
+              #jobs.cabal2nix.x86_64-darwin
               jobs.ghc.x86_64-darwin
               jobs.git.x86_64-darwin
               jobs.go.x86_64-darwin
