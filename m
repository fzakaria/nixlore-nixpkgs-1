From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ibm-plex: 6.4.0 -> 1.1.0, add @ryanccn as maintainer
Date: Thu, 14 Nov 2024 13:53:51 +0000
Message-ID: <355652.rc1842260817@nixpkgs.nixlore.dev>
In-Reply-To: <355652.patch.da4a805906b5@nixpkgs.nixlore.dev>
References: <355652@nixpkgs.nixlore.dev> <355652.patch.da4a805906b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355652#discussion_r1842260817
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ib/ibm-plex/package.nix b/pkgs/by-name/ib/ibm-plex/package.nix
> @@ -1,28 +1,59 @@
> [...]
> +      (builtins.attrNames availableFamilies)
> +    else
> +      let
> +        unknown = lib.subtractLists (builtins.attrNames availableFamilies) families;
> +      in
> +      if (unknown != [ ]) then throw "Unknown font(s): ${lib.concatStringsSep " " unknown}" else families;
> +in
> +stdenvNoCC.mkDerivation {

it would be better to `assert` this
```suggestion
  availableFamilyNames = builtins.attrNames availableFamilies;

  selectedFamilies =
    if (families == [ ]) then
      availableFamilyNames
    else
      families;
      
  unknownFamilies = lib.substractLists availableFamilynames families;
in
assert lib.assertMsg (unknownFamilies == [ ]) "Unknown font(s): ${toString unknownFamilies";
stdenvNoCC.mkDerivation {
```
