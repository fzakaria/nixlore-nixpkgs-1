From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.diskcache: enable tests on darwin
Date: Tue, 08 Jul 2025 19:09:57 +0000
Message-ID: <423570.patch.17d895967ab1@nixpkgs.nixlore.dev>
In-Reply-To: <423570@nixpkgs.nixlore.dev>
References: <423570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423570/commits/17d895967ab172853274949f70f3568f171bc4a1
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/diskcache/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/diskcache/default.nix b/pkgs/development/python-modules/diskcache/default.nix
index 302eb675c39d..75ea4bb1df5b 100644
--- a/pkgs/development/python-modules/diskcache/default.nix
+++ b/pkgs/development/python-modules/diskcache/default.nix
@@ -31,9 +31,6 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  # Darwin sandbox causes most tests to fail
-  doCheck = !stdenv.hostPlatform.isDarwin;
-
   disabledTests = [
     # Very time sensitive, can fail on over subscribed machines
     "test_incr_update_keyerror"
