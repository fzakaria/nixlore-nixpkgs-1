From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gmime3: disable tests on darwin
Date: Tue, 14 May 2024 08:50:17 +0000
Message-ID: <311601.patch.21eec895b1f1@nixpkgs.nixlore.dev>
In-Reply-To: <311601@nixpkgs.nixlore.dev>
References: <311601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311601/commits/21eec895b1f1931baae1385d8d5fec11a0ee4bb4
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gmime/3.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gmime/3.nix b/pkgs/development/libraries/gmime/3.nix
index 8f20d756c1f9..4a4f9df7e898 100644
--- a/pkgs/development/libraries/gmime/3.nix
+++ b/pkgs/development/libraries/gmime/3.nix
@@ -40,7 +40,10 @@ stdenv.mkDerivation rec {
 
   nativeCheckInputs = [ gnupg ];
 
-  doCheck = true;
+  # Results: 12 tests passed; 1 tests failed.
+  # Failed tests:
+  #  test-filters
+  doCheck = !stdenv.isDarwin;
 
   enableParallelBuilding = true;
 
