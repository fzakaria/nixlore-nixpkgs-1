From: "snaakey" <snaakey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/conduwuit: init
Date: Wed, 20 Nov 2024 16:36:20 +0000
Message-ID: <353651.rc1850643965@nixpkgs.nixlore.dev>
In-Reply-To: <353651.patch.5161dce85569@nixpkgs.nixlore.dev>
References: <353651@nixpkgs.nixlore.dev> <353651.patch.5161dce85569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353651#discussion_r1850643965
X-GitHub-Login: snaakey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/conduwuit.nix b/nixos/modules/services/matrix/conduwuit.nix
> @@ -0,0 +1,245 @@
> [...]
> +            example = "example.com";
> +            description = "The server_name is the name of this server. It is used as a suffix for user # and room ids.";
> +          };
> +          global.address = lib.mkOption {
> +            type = lib.types.nullOr (
> +              lib.types.oneOf [
> +                lib.types.str
> +                (lib.types.listOf lib.types.str)

```suggestion
                lib.types.nonEmptyStr
                (lib.types.listOf lib.types.nonEmptyStr)
```
