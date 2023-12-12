From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] release-python.nix: remove dreamed-up config option
Date: Tue, 12 Dec 2023 16:51:47 +0000
Message-ID: <273790.patch.002861bb572d@nixpkgs.nixlore.dev>
In-Reply-To: <273790@nixpkgs.nixlore.dev>
References: <273790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273790/commits/002861bb572de737edab426a456163268afe1e7e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason I had the impression this option existed, but it doesn't.

Sadly `nixpkgs.config` is a freeform type attrset, that wouldn't even
bark at me, so I didn't notice this will testing.
---
 pkgs/top-level/release-python.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/release-python.nix b/pkgs/top-level/release-python.nix
index d1baf51745c7..ec5255362bcc 100644
--- a/pkgs/top-level/release-python.nix
+++ b/pkgs/top-level/release-python.nix
@@ -11,7 +11,6 @@
 , # Attributes passed to nixpkgs. Don't build packages marked as unfree.
   nixpkgsArgs ? { config = {
     allowUnfree = false;
-    allowInsecure = false;
     inHydra = true;
     permittedInsecurePackages = [
       # Keep evaluating home-assistant, which is transitively affected
