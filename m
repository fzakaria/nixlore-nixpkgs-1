From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] litra: init at 2.3.1
Date: Fri, 23 May 2025 09:10:51 +0000
Message-ID: <408988.rc2104172226@nixpkgs.nixlore.dev>
In-Reply-To: <408988.patch.05600e8b4647@nixpkgs.nixlore.dev>
References: <408988@nixpkgs.nixlore.dev> <408988.patch.05600e8b4647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408988#discussion_r2104172226
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/litra-autotoggle.nix b/nixos/modules/services/hardware/litra-autotoggle.nix
> @@ -0,0 +1,73 @@
> [...]
> +{
> +  options = {
> +    services.litra-autotoggle = {
> +      enable = lib.mkEnableOption "Automatically turn your Logitech Litra device on when your webcam turns on, and off when your webcam turns off";
> +
> +      serialNumber = lib.mkOption {
> +        type = lib.types.nullOr lib.types.str;
> +        description = "The serial number of the Logitech Litra device. You can get the serial number using the litra devices command in the litra CLI.";

```suggestion
        description = ''
          The serial number of the Logitech Litra device. You can get
          the serial number using the litra devices command in the litra CLI.
        '';
```

Also for other descriptions. There's not a strict limit for this but don't be too long.
