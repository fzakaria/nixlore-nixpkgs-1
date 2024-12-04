From: "kusold" <kusold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] caddy: add suport for compiling Caddy with plugins
Date: Wed, 04 Dec 2024 06:22:45 +0000
Message-ID: <358586.rc1868783011@nixpkgs.nixlore.dev>
In-Reply-To: <358586.patch.4642e27d9ac8@nixpkgs.nixlore.dev>
References: <358586@nixpkgs.nixlore.dev> <358586.patch.4642e27d9ac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358586#discussion_r1868783011
X-GitHub-Login: kusold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caddy/package.nix b/pkgs/by-name/ca/caddy/package.nix
> @@ -61,12 +66,83 @@ buildGoModule {
> [...]
> +            for i in "''${!notfound[@]}"; do
> +              if [[ ''${notfound[i]} = ''${module} ]]; then
> +                unset 'notfound[i]'
> +              fi
> +            done
> +          done < <($out/bin/caddy build-info)
> +          if (( ''${#notfound[@]} )); then
> +            >&2 echo "Plugins not found: ''${notfound[@]}"

I ran into an issue with this check when plugin versions are specified as git-shas.

When given the input:
```
    plugins = [
      "github.com/caddy-dns/cloudflare@89f16b99c18ef49c8bb470a82f895bce01cbaece"
      "github.com/dulli/caddy-wol@c0d58507c9037191aa9622d531a001db619dd543"
    ];
    hash = "sha256-pKiL3bGcFVcD7r67mY9RtAEHDJc+gq3vz8DkZYssfb4=";
```

caddy build-info contains:
```
...
dep     github.com/caddy-dns/cloudflare v0.0.0-20240703190432-89f16b99c18e
...
dep     github.com/dulli/caddy-wol      v1.0.1-0.20240903185854-c0d58507c903
...
```
This causes this check to fail because the versions were substituted. If I update my input to the versions, it works:

```
plugins = [
      "github.com/caddy-dns/cloudflare@v0.0.0-20240703190432-89f16b99c18e"
      "github.com/dulli/caddy-wol@v1.0.1-0.20240903185854-c0d58507c903"
    ];
    hash = "sha256-pKiL3bGcFVcD7r67mY9RtAEHDJc+gq3vz8DkZYssfb4=";
```


Do you need to check for the version, or is matching the module sufficient?
