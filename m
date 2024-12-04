From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] caddy: add suport for compiling Caddy with plugins
Date: Wed, 04 Dec 2024 17:22:45 +0000
Message-ID: <358586.rc1869982579@nixpkgs.nixlore.dev>
In-Reply-To: <358586.rc1868783011@nixpkgs.nixlore.dev>
References: <358586@nixpkgs.nixlore.dev> <358586.rc1868783011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358586#discussion_r1869982579
X-GitHub-Login: stepbrobd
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

IMO checking module + version is better, and you can get the format it wants beforehand with `go get` and check the `go.mod` file
