From: "Axel Karjalainen" <axel@axka.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/cgit: use alias option for assets
Date: Sun, 16 Mar 2025 18:20:20 +0000
Message-ID: <390448.patch.d634694bdde8@nixpkgs.nixlore.dev>
In-Reply-To: <390448@nixpkgs.nixlore.dev>
References: <390448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390448/commits/d634694bdde8c249dc661ca79789a2b9aa6f860b
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it easier to replace an asset by just setting the Nginx
virtual host's `locations."= robots.txt".alias`. Previously you had to
either replace the extraConfig with mkForce or clear it and use the
`alias` option.
---
 nixos/modules/services/networking/cgit.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/cgit.nix b/nixos/modules/services/networking/cgit.nix
index 9c1f1bf7bf8e..c9abf022932f 100644
--- a/nixos/modules/services/networking/cgit.nix
+++ b/nixos/modules/services/networking/cgit.nix
@@ -256,9 +256,7 @@ in
             (genAttrs' [ "cgit.css" "cgit.png" "favicon.ico" "robots.txt" ] (
               fileName:
               lib.nameValuePair "= ${stripLocation cfg}/${fileName}" {
-                extraConfig = ''
-                  alias ${cfg.package}/cgit/${fileName};
-                '';
+                alias = lib.mkDefault "${cfg.package}/cgit/${fileName}";
               }
             ))
             // {
