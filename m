From: "Danila Danko" <br4ch1st0chr0n3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] types.nix: fix nonEmptyListOf
Date: Mon, 29 Jan 2024 19:31:42 +0000
Message-ID: <284829.patch.ad853c13680a@nixpkgs.nixlore.dev>
In-Reply-To: <284829@nixpkgs.nixlore.dev>
References: <284829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284829/commits/ad853c13680ac6c28ebe9a13a5b2973eb7573221
X-GitHub-Login: deemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/types.nix b/lib/types.nix
index cea63c598321..7b2062f13059 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -557,6 +557,7 @@ rec {
       in list // {
         description = "non-empty ${optionDescriptionPhrase (class: class == "noun") list}";
         emptyValue = { }; # no .value attr, meaning unset
+        substSubModules = m: nonEmptyListOf (elemType.substSubModules m);
       };
 
     attrsOf = elemType: mkOptionType rec {
