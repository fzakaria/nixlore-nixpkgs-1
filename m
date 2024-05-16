From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add thunderbird policies
Date: Thu, 16 May 2024 06:07:51 +0000
Message-ID: <311669.rc1602669192@nixpkgs.nixlore.dev>
In-Reply-To: <311669.patch.70b284d60cbd@nixpkgs.nixlore.dev>
References: <311669@nixpkgs.nixlore.dev> <311669.patch.70b284d60cbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311669#discussion_r1602669192
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/thunderbird.nix b/nixos/modules/programs/thunderbird.nix
> @@ -0,0 +1,97 @@
> [...]
> +        - `"locked"`: Preferences appear as default and can't be changed.
> +        - `"user"`: Preferences appear as changed.
> +        - `"clear"`: Value has no effect. Resets to factory defaults on each startup.
> +      '';
> +    };
> +  };
> +
> +  config = {

```suggestion
  config = lib.mkIf cfg.enable {
```

Otherwise this would be applied to all configurations.
