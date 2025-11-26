From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/chromium: simple option to install chromium system-wide
Date: Wed, 26 Nov 2025 18:04:08 +0000
Message-ID: <394028.rc2566008761@nixpkgs.nixlore.dev>
In-Reply-To: <394028.patch.c607c80daea8@nixpkgs.nixlore.dev>
References: <394028@nixpkgs.nixlore.dev> <394028.patch.c607c80daea8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394028#discussion_r2566008761
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/chromium.nix b/nixos/modules/programs/chromium.nix
> @@ -15,14 +15,85 @@ let
> [...]
>      programs.chromium = {
> -      enable = lib.mkEnableOption "policies for chromium based browsers like Chromium, Google Chrome or Brave";
> +      enable = lib.mkEnableOption "Enable Chrome or Chromium browser";
> +
> +      # Intentionally set to `null` in order to keep the old behaviour
> +      package = lib.mkOption {
> +        type = lib.types.package;
> +        default = null;

The option type is wrong.

Something as simple as enabling the module

```nix
programs.chromium.enable = true;
```

is failing to eval:

```
error: A definition for option `programs.chromium.package' is not of type `package'. Definition values:
- In `./nixpkgs/nixos/modules/programs/chromium.nix': null
```


```suggestion
        type = with lib.types; nullOr package;
        default = null;
```
