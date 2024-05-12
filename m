From: "importantblimp" <importantblimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/input-method: deprecate .enabled option; add .type and .enable options
Date: Sun, 12 May 2024 07:08:41 +0000
Message-ID: <310708.rc1597567865@nixpkgs.nixlore.dev>
In-Reply-To: <310708.rc1597345108@nixpkgs.nixlore.dev>
References: <310708@nixpkgs.nixlore.dev> <310708.rc1597345108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310708#discussion_r1597567865
X-GitHub-Login: importantblimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/i18n/input-method/default.nix b/nixos/modules/i18n/input-method/default.nix
> @@ -28,8 +30,10 @@ in
>  {
>    options.i18n = {
>      inputMethod = {
> -      enabled = mkOption {
> -        type    = types.nullOr (types.enum [ "ibus" "fcitx5" "nabi" "uim" "hime" "kime" ]);
> +      enabled = mkEnableOption "an additional input method type";

I've made both of these changes, but they seem to be mutually exclusive, and the two tests are now failing.

Am I just doing it wrong? I'd appreciate your guidance.

Test with new style config (`nix-build -A nixosTests.installed-tests.ibus`), where the error is in the module definition itself:
```
error:
       Failed assertions:
       - The option definition `i18n.inputMethod.enabled' in `/home/gy/src/nixpkgs/nixos/modules/i18n/input-method/default.nix' no longer has any effect; please remove it.
       Use <literal>i18n.inputMethod.type and .enable = true; instead<literal>

```
Test with old style config (`nix-build -A nixosTests.fcitx5`):
```
error: The option `i18n.inputMethod.enabled' can no longer be used since it's been removed. Use <literal>i18n.inputMethod.type and .enable = true; instead<literal>
```
