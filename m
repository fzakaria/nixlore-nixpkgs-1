From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/conduwuit: init
Date: Thu, 05 Dec 2024 15:45:01 +0000
Message-ID: <353651.rc1871620483@nixpkgs.nixlore.dev>
In-Reply-To: <353651.patch.5161dce85569@nixpkgs.nixlore.dev>
References: <353651@nixpkgs.nixlore.dev> <353651.patch.5161dce85569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353651#discussion_r1871620483
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/conduwuit.nix b/nixos/modules/services/matrix/conduwuit.nix
> @@ -0,0 +1,299 @@
> [...]
> +              is left at the default value `conduwuit, and a static group if {option}`services.conduwuit.group`
> +              is left at the default value `conduwuit`, since this is the intended way how
> +              unix sockets should be used with conduwuit.
> +            '';
> +          };
> +          global.unix_socket_perms = lib.mkOption {
> +            type = lib.types.ints.positive;
> +            default = 660;

```suggestion
            default = "0660";
```
