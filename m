From: "Linus Vettiger" <linus4123@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages.sym: mark broken on darwin
Date: Sun, 24 Nov 2024 10:26:04 +0000
Message-ID: <358661.patch.3ca6fd4237fb@nixpkgs.nixlore.dev>
In-Reply-To: <358661@nixpkgs.nixlore.dev>
References: <358661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358661/commits/3ca6fd4237fba891e0c4ac94198b099fcaa988b4
X-GitHub-Login: Linschlager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-darwin.nix       | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
index 71eacac9d63b..8cf2adcf5964 100644
--- a/pkgs/development/haskell-modules/configuration-darwin.nix
+++ b/pkgs/development/haskell-modules/configuration-darwin.nix
@@ -306,6 +306,11 @@ self: super: ({
     __darwinAllowLocalNetworking = true;
   });
 
+<<<<<<< HEAD
+=======
+<<<<<<< HEAD
+<<<<<<< HEAD
+>>>>>>> 7fbe1a165877 (haskellPackages.sym: mark broken on darwin)
   # network requires `IP_RECVTOS`, which was added in 10.15.
   network =
     if lib.versionOlder (lib.getVersion pkgs.apple-sdk) "10.15" then
@@ -313,6 +318,15 @@ self: super: ({
     else
       super.network;
 
+<<<<<<< HEAD
+=======
+=======
+>>>>>>> bc99f0f4d6ac (Merge pull request #269316 from r-ryantm/auto-update/ddns-go)
+=======
+  sym = markBroken super.sym;
+
+>>>>>>> 91e05edae505 (haskellPackages.sym: mark broken on darwin)
+>>>>>>> 7fbe1a165877 (haskellPackages.sym: mark broken on darwin)
   foldl = overrideCabal (drv: {
     postPatch = ''
       # This comment has been inserted, so the derivation hash changes, forcing
