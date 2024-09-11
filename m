From: "Lin Yinfeng" <lin.yinfeng@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/userborn: convert users.users.<name>.home to string
Date: Wed, 11 Sep 2024 10:33:17 +0000
Message-ID: <341180.patch.33e796b66f7b@nixpkgs.nixlore.dev>
In-Reply-To: <341180@nixpkgs.nixlore.dev>
References: <341180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341180/commits/33e796b66f7b3abab76215c560e339183628e39d
X-GitHub-Login: linyinfeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `opts.home` is not a string, an evaluation failure occurs in
`mapAttrs'`. Converting `opts.home` to string solves this issue.

The type of `users.users.<name>.home` is `lib.types.path`. Values
other than strings, e.g., derivations can also have the type
`lib.types.path`.
---
 nixos/modules/services/system/userborn.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/system/userborn.nix b/nixos/modules/services/system/userborn.nix
index 9d97701f391d..07e8be34266e 100644
--- a/nixos/modules/services/system/userborn.nix
+++ b/nixos/modules/services/system/userborn.nix
@@ -97,7 +97,7 @@ in
       # home.
       tmpfiles.settings.home-directories = lib.mapAttrs' (
         username: opts:
-        lib.nameValuePair opts.home {
+        lib.nameValuePair (toString opts.home) {
           d = {
             mode = opts.homeMode;
             user = username;
