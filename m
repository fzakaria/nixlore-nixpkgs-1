From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.watchfiles: fix aarch64-linux cross compilation
Date: Sun, 15 Dec 2024 19:28:38 +0000
Message-ID: <365422.patch.f4ee239a9878@nixpkgs.nixlore.dev>
In-Reply-To: <365422@nixpkgs.nixlore.dev>
References: <365422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365422/commits/f4ee239a9878c6ad9afb9880627af8a3f7c5ce8a
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/watchfiles/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/watchfiles/default.nix b/pkgs/development/python-modules/watchfiles/default.nix
index 705be5e6c047..469bd8216f89 100644
--- a/pkgs/development/python-modules/watchfiles/default.nix
+++ b/pkgs/development/python-modules/watchfiles/default.nix
@@ -14,6 +14,7 @@
   pytestCheckHook,
   CoreServices,
   libiconv,
+  python,
 }:
 
 buildPythonPackage rec {
@@ -35,6 +36,9 @@ buildPythonPackage rec {
     outputHashes."notify-6.1.1" = "sha256-lT3R5ZQpjx52NVMEKTTQI90EWT16YnbqphqvZmNpw/I=";
   };
 
+  # Fixes cross compilation to aarch64-linux
+  maturinBuildFlags = [ "--interpreter ${python.executable}" ];
+
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
     CoreServices
     libiconv
