From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ray: re-add empty set fallback
Date: Tue, 24 Dec 2024 02:52:55 +0000
Message-ID: <367782.patch.2663f02a511f@nixpkgs.nixlore.dev>
In-Reply-To: <367782@nixpkgs.nixlore.dev>
References: <367782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367782/commits/2663f02a511fc4599e11946acf09330eaaa491d5
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ray/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ray/default.nix b/pkgs/development/python-modules/ray/default.nix
index 7e72996bd9dd..7af71b0ccbf2 100644
--- a/pkgs/development/python-modules/ray/default.nix
+++ b/pkgs/development/python-modules/ray/default.nix
@@ -87,7 +87,7 @@ buildPythonPackage rec {
       python = pyShortVersion;
       abi = pyShortVersion;
       platform = "manylinux2014_x86_64";
-      hash = binary-hashes.${pyShortVersion};
+      hash = binary-hashes.${pyShortVersion} or { };
     };
 
   nativeBuildInputs = [
