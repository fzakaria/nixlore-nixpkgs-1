From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeFontsConf: add impureFontDirectories argument
Date: Tue, 26 Mar 2024 15:06:16 +0000
Message-ID: <270245.c2020686249@nixpkgs.nixlore.dev>
In-Reply-To: <270245@nixpkgs.nixlore.dev>
References: <270245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270245#issuecomment-2020686249
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xworld21 so I thought I would be able to do `makeFontsConf =  pkgs.makeFontsConf.override{impureFontDirectories = [];});`

but this ends up with
```
       … while calling 'optionalString'
         at /nix/store/hnrjmcjdbfslwlx5l3bvfbh3q683ar1v-source/lib/strings.nix:256:5:
          255|     # String to return if condition is true
          256|     string: if cond then string else "";
             |     ^
          257|

       error: expected a set but found a function: «lambda @ /nix/store/hnrjmcjdbfslwlx5l3bvfbh3q683ar1v-source/pkgs/top-level/all-packages.nix:21155:52»
```
and I only now realized the function is implemented like:
```
  makeFontsConf = let fontconfig_ = fontconfig; in {fontconfig ? fontconfig_, fontDirectories}:
    callPackage ../development/libraries/fontconfig/make-fonts-conf.nix {
      inherit fontconfig fontDirectories;
    };
```
I think it would be more correct to swap the positions of fontconfig and impureFontDirectories since fontconfig is a library and `impureFontDirectories`looks more like a fonction input similar to fontDirectories.
So for me it would look more like:
```
   makeFontsConf = callPackage ../development/libraries/fontconfig/make-fonts-conf.nix {
      inherit fontconfig fontDirectories;
    };
```
and in  ../development/libraries/fontconfig/make-fonts-conf.nix
```
{ runCommand, stdenv, lib, libxslt, fontconfig, dejavu_fonts
, fontConfig # <- moved here as a dependency
}:
# function arguments
{ fontDirectories, impureFontDirectories ? [...] }:
runCommand

```
I find it more readable and more inline with what we find in nixpkgs. I think we might even avoid rebuilds ?! What do you think ? I can submit the PR if you prefer.
