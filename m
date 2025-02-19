From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/27] python3Packages.blivet: remove dontUseSetuptoolsCheck specification
Date: Wed, 19 Feb 2025 21:58:49 +0000
Message-ID: <383487.patch.f5afa98f5852@nixpkgs.nixlore.dev>
In-Reply-To: <383487@nixpkgs.nixlore.dev>
References: <383487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383487/commits/f5afa98f5852e55aea243fd6eff80e8a6b8aa49d
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setuptooolsCheckHooks has been removed.
---
 pkgs/development/python-modules/blivet/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/blivet/default.nix b/pkgs/development/python-modules/blivet/default.nix
index 3ddfbf0b8503..fe09f4028541 100644
--- a/pkgs/development/python-modules/blivet/default.nix
+++ b/pkgs/development/python-modules/blivet/default.nix
@@ -92,10 +92,6 @@ buildPythonPackage rec {
   # TODO: Write a NixOS VM test?
   doCheck = false;
 
-  # Fails with: TypeError: don't know how to make test from:
-  # <blivet.static_data.luks_data.LUKS_Data object at 0x7ffff4a34b90>
-  dontUseSetuptoolsCheck = true;
-
   meta = {
     description = "Python module for system storage configuration";
     homepage = "https://github.com/storaged-project/blivet";
