From: "nobodyinperson" <nobodyinperson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing spell check of corresponding user locale by default
Date: Thu, 24 Apr 2025 11:46:18 +0000
Message-ID: <312595.c2827329541@nixpkgs.nixlore.dev>
In-Reply-To: <312595@nixpkgs.nixlore.dev>
References: <312595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312595#issuecomment-2827329541
X-GitHub-Login: nobodyinperson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the second point, something like this does it for me:

```nix
{ lib, pkgs, config, ... }: {
  # auto-add relevant hunspell dictionaries
  environment.systemPackages = let
    # localeName "en_US.UTF-8/UTF-8" → "en_US"
    localeName = locale: builtins.head (lib.strings.splitString "." locale);
    # locale2pkg "en_US" → pkgs.hunspellDicts.en_US
    locale2pkg = locale: pkgs.hunspellDicts.${localeName locale} or null;
    # dicts = [ pkgs.hunspellDicts.en_US ... ]
    dicts = builtins.filter lib.attrsets.isDerivation
      (map locale2pkg config.i18n.supportedLocales);
  in [ pkgs.hunspell ] ++ dicts;
}
```
