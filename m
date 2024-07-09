From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/tests/nginx-sso: use '_secret'
Date: Tue, 09 Jul 2024 13:18:20 +0000
Message-ID: <325838.patch.58a1a6107df6@nixpkgs.nixlore.dev>
In-Reply-To: <325838@nixpkgs.nixlore.dev>
References: <325838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325838/commits/58a1a6107df682c4fd8ebfcd3fc91f2eee3c314e
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/nginx-sso.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/nginx-sso.nix b/nixos/tests/nginx-sso.nix
index 221c5f4ed905..607d19dc2b12 100644
--- a/nixos/tests/nginx-sso.nix
+++ b/nixos/tests/nginx-sso.nix
@@ -11,7 +11,9 @@ import ./make-test-python.nix ({ pkgs, ... }: {
         listen = { addr = "127.0.0.1"; port = 8080; };
 
         providers.token.tokens = {
-          myuser = "MyToken";
+          myuser = {
+            _secret = pkgs.writeText "secret-token" "MyToken";
+          };
         };
 
         acl = {
