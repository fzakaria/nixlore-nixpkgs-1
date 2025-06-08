From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vintagestory: init at 1.20.11
Date: Sun, 08 Jun 2025 17:05:15 +0000
Message-ID: <414845.rc2134772022@nixpkgs.nixlore.dev>
In-Reply-To: <414845.patch.e29d673ab226@nixpkgs.nixlore.dev>
References: <414845@nixpkgs.nixlore.dev> <414845.patch.e29d673ab226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414845#discussion_r2134772022
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/vintagestory.nix b/nixos/modules/services/games/vintagestory.nix
> @@ -0,0 +1,118 @@
> [...]
> +      example = "127.0.0.1";
> +      type = with lib.types; nullOr singleLineStr;
> +    };
> +
> +    port = lib.mkOption {
> +      description = "The port that the server will bind to";
> +      default = 42420;
> +      type = lib.types.ints.between 1 65535;

We have a type for that

```suggestion
      type = lib.types.port;
```
