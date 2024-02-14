From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wastebin: init at 2.4.3
Date: Wed, 14 Feb 2024 04:18:51 +0000
Message-ID: <287455.rc1488864244@nixpkgs.nixlore.dev>
In-Reply-To: <287455.patch.3bc61ad7ff49@nixpkgs.nixlore.dev>
References: <287455@nixpkgs.nixlore.dev> <287455.patch.3bc61ad7ff49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287455#discussion_r1488864244
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/wastebin.nix b/nixos/modules/services/misc/wastebin.nix
> @@ -0,0 +1,164 @@
> [...]
> +          };
> +
> +          WASTEBIN_CACHE_SIZE = mkOption {
> +            default = 128;
> +            type = types.int;
> +            description = lib.mdDoc ''
> +              Number of rendered syntax highlight items to cache. Can be disabled by setting to 0.
> +            '';

```suggestion
            description = "Number of rendered syntax highlight items to cache. Can be disabled by setting to 0.";
```
`lib.mdDoc` is now just an alias and can be safely removed everywhere.
see https://github.com/NixOS/nixpkgs/commit/d36f950d405369abca5144b14a201bc25c4a080a and https://github.com/NixOS/nixpkgs/pull/237557

also, single line strings should use `"foo"` .

this goes for every instance of this pattern but i wont comment on them all.
