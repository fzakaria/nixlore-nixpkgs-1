From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ibus: don't check meta.isIbusEngine for ibus.engines elements
Date: Mon, 19 May 2025 18:41:57 +0000
Message-ID: <408518.rc2096297554@nixpkgs.nixlore.dev>
In-Reply-To: <408518.patch.56fdec8d524e@nixpkgs.nixlore.dev>
References: <408518@nixpkgs.nixlore.dev> <408518.patch.56fdec8d524e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408518#discussion_r2096297554
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/i18n/input-method/ibus.nix b/nixos/modules/i18n/input-method/ibus.nix
> @@ -40,7 +35,7 @@ in
>    options = {
>      i18n.inputMethod.ibus = {
>        engines = lib.mkOption {

(Let's start a new thread to discuss this alternative method.)

Instead of checking nothing, we can use a more popular method to check that packages are from a specific package set.  This way we can both deleting `meta.isIbusEngine` and checking something.

```nix
      engines = lib.mkOption {
        type = lib.types.functionTo (lib.types.listOf lib.types.package);
        default = ibus-engines: [ ];
        defaultText = lib.literalExpression "ibus-engines: [ ]";
        example = lib.literalExpression "ibus-engines: [ ibus-engines.mozc ibus-engines.hangul ]";
      }
```

This "check" is less strict than the original one because you can add anything if you want: `engin = ibus-engines: [ ibus-engines.mozc pkgs.hello ];`.  This can be viewed as both an advantage and a disadvantage though.
