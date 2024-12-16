From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.watchfiles: the maturin fix is no longer needed
Date: Mon, 16 Dec 2024 09:19:14 +0000
Message-ID: <365540.patch.4ad0ed834882@nixpkgs.nixlore.dev>
In-Reply-To: <365540@nixpkgs.nixlore.dev>
References: <365540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365540/commits/4ad0ed83488265290723aa1ec704af38a196df9a
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/watchfiles/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/watchfiles/default.nix b/pkgs/development/python-modules/watchfiles/default.nix
index 469bd8216f89..705be5e6c047 100644
--- a/pkgs/development/python-modules/watchfiles/default.nix
+++ b/pkgs/development/python-modules/watchfiles/default.nix
@@ -14,7 +14,6 @@
   pytestCheckHook,
   CoreServices,
   libiconv,
-  python,
 }:
 
 buildPythonPackage rec {
@@ -36,9 +35,6 @@ buildPythonPackage rec {
     outputHashes."notify-6.1.1" = "sha256-lT3R5ZQpjx52NVMEKTTQI90EWT16YnbqphqvZmNpw/I=";
   };
 
-  # Fixes cross compilation to aarch64-linux
-  maturinBuildFlags = [ "--interpreter ${python.executable}" ];
-
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
     CoreServices
     libiconv
