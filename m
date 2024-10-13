From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] lib.systems.inspect: handle string to prevent failure with CuboCore.corepdf
Date: Sun, 13 Oct 2024 05:01:31 +0000
Message-ID: <348192.patch.b5d529d99148@nixpkgs.nixlore.dev>
In-Reply-To: <348192@nixpkgs.nixlore.dev>
References: <348192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348192/commits/b5d529d9914893950848a89168c8b6a8058cd227
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/inspect.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
index bc6cb2fbc075..4e7a0edd2b00 100644
--- a/lib/systems/inspect.nix
+++ b/lib/systems/inspect.nix
@@ -141,7 +141,8 @@ rec {
         map (attr2:
           recursiveUpdateUntil
             (path: subattr1: subattr2:
-              if (builtins.intersectAttrs subattr1 subattr2) == {} || subattr1 == subattr2
+              if (builtins.isString subattr2) then true
+              else if (builtins.intersectAttrs subattr1 subattr2) == {} || subattr1 == subattr2
               then true
               else throw ''
                 pattern conflict at path ${toString path}:
