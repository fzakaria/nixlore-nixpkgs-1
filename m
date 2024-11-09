From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] python3Packages.certbot-dns-inwx: fix broken pytestImportsCheck
Date: Sat, 09 Nov 2024 17:17:31 +0000
Message-ID: <354811.patch.5eeb03141c42@nixpkgs.nixlore.dev>
In-Reply-To: <354811@nixpkgs.nixlore.dev>
References: <354811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354811/commits/5eeb03141c423999ad500fedc25cbf579765627e
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This surely was intended to be an imports check, judging by the content
of the list. Setting pytestCheckHook like that surely makes no sense.
---
 pkgs/development/python-modules/certbot-dns-inwx/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/certbot-dns-inwx/default.nix b/pkgs/development/python-modules/certbot-dns-inwx/default.nix
index 08c83c264bca..81b20f23ff79 100644
--- a/pkgs/development/python-modules/certbot-dns-inwx/default.nix
+++ b/pkgs/development/python-modules/certbot-dns-inwx/default.nix
@@ -24,7 +24,7 @@ buildPythonPackage rec {
   # Doesn't have any tests
   doCheck = false;
 
-  pytestCheckHook = [ "certbot_dns_inwx" ];
+  pytestImportsCheck = [ "certbot_dns_inwx" ];
 
   meta = with lib; {
     description = "INWX DNS Authenticator plugin for Certbot";
