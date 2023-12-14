From: "Matthieu Coudron" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.generators: made toLua accept derivations too
Date: Thu, 14 Dec 2023 21:46:39 +0000
Message-ID: <274308.patch.794808ac5421@nixpkgs.nixlore.dev>
In-Reply-To: <274308@nixpkgs.nixlore.dev>
References: <274308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274308/commits/794808ac5421e026239c977c5137c04fd732c436
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While trying to extend generateLuarocksConfig, I had infinite loops caused by toLua considering derivations as attrSets
---
 lib/generators.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/lib/generators.nix b/lib/generators.nix
index 8e93ed04916e..ed59654cc07e 100644
--- a/lib/generators.nix
+++ b/lib/generators.nix
@@ -525,6 +525,8 @@ ${expr "" v}
           "(${v.expr})"
         else if v == { } then
           "{}"
+        else if libAttr.isDerivation v then
+          ''"${toString v}"''
         else
           "{${introSpace}${concatItems (
             lib.attrsets.mapAttrsToList (key: value: "[${builtins.toJSON key}] = ${toLua innerArgs value}") v
