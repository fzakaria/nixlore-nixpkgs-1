From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] caddy: add suport for compiling Caddy with plugins
Date: Sun, 24 Nov 2024 01:23:09 +0000
Message-ID: <358586.rc1855324358@nixpkgs.nixlore.dev>
In-Reply-To: <358586.patch.4642e27d9ac8@nixpkgs.nixlore.dev>
References: <358586@nixpkgs.nixlore.dev> <358586.patch.4642e27d9ac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358586#discussion_r1855324358
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caddy/package.nix b/pkgs/by-name/ca/caddy/package.nix
> @@ -61,12 +65,53 @@ buildGoModule {
> [...]
> +      inherit (nixosTests) caddy;
> +      version = testers.testVersion {
> +        command = "${caddy}/bin/caddy version";
> +        package = caddy;
> +      };
>      };
> +    withPlugins =
> +      { plugins

Quick question, should we make the build fail if a plugin is provided without the version string?

For example:

```nix
pkgs.caddy.withPlugins {
  plugins = [ "github.com/caddy-dns/powerdns@v1.0.1" "github.com/caddy-dns/cloudflare" ];
  hash = "sha256-AoW35l7QkXunjBzZ43IlyU3UkVXw2D4eyc1jx8xpT0U=";
}
```

After testing this on my darwin machine, I have the following:


```console
$ /nix/store/icp2z20hpf2ps7g4n5rzqdkg5qsjp38z-caddy-2.8.4/bin/caddy build-info
...
dep	github.com/caddy-dns/cloudflare	v0.0.0-20240703190432-89f16b99c18e
dep	github.com/caddy-dns/powerdns	v1.0.1	
...
```
