From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonfire-nvr: fix missing UI
Date: Sun, 03 Aug 2025 23:36:06 +0000
Message-ID: <422548.rc2250184319@nixpkgs.nixlore.dev>
In-Reply-To: <422548.patch.eded037e5355@nixpkgs.nixlore.dev>
References: <422548@nixpkgs.nixlore.dev> <422548.patch.eded037e5355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422548#discussion_r2250184319
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moonfire-nvr/package.nix b/pkgs/by-name/mo/moonfire-nvr/package.nix
> @@ -1,73 +1,82 @@
> [...]
> +        pname
> +        version
> +        src
> +        sourceRoot
> +        ;
> +
> +      hash = "sha256-WY7PKVIk4ifFn6GCKYNoiCKhK1lUjwSLeC7yEDmiPWk=";
> +      fetcherVersion = 9;

The hash have set is using fetcher version 1, and the latest supported is 2. Setting it to a higher version may result in "random" hash mismatches which are not fun to debug. Documentation: https://nixos.org/manual/nixpkgs/stable/#javascript-pnpm-fetcherVersion

(Upon merging, the package would fail to build due to https://github.com/NixOS/nixpkgs/pull/427828, as intended.)

```suggestion
      fetcherVersion = 1;
```
