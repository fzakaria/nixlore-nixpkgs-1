From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scala: refactor bare to passthru
Date: Wed, 18 Jun 2025 17:20:31 +0000
Message-ID: <417914.patch.29ebc6ff472c@nixpkgs.nixlore.dev>
In-Reply-To: <417914@nixpkgs.nixlore.dev>
References: <417914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417914/commits/29ebc6ff472c8aaabf2561e7eb51455c800fc3b4
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `.bare` attribute is probably only supposed to be used inside
nixpkgs, i.e. for `scala-next`. Still, this link breaks in some obscure
override scenarios, so let's improve that with a passthru.

Also: Any attribute concatenation onto the result of mkDerivation will
break some overrideability.
---
 pkgs/development/compilers/scala/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/scala/default.nix b/pkgs/development/compilers/scala/default.nix
index 8d27707dff7f..ab8fa942952e 100644
--- a/pkgs/development/compilers/scala/default.nix
+++ b/pkgs/development/compilers/scala/default.nix
@@ -32,7 +32,6 @@ stdenv.mkDerivation {
   '';
 
   inherit (bare) meta;
-}
-// {
-  inherit bare;
+
+  passthru = { inherit bare; };
 }
