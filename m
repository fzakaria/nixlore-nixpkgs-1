From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] angie: init at 1.4.0
Date: Sun, 17 Dec 2023 12:57:31 +0000
Message-ID: <268806.rc1429152388@nixpkgs.nixlore.dev>
In-Reply-To: <268806.patch.c580ebee409e@nixpkgs.nixlore.dev>
References: <268806@nixpkgs.nixlore.dev> <268806.patch.c580ebee409e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268806#discussion_r1429152388
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/angie/console-light.nix b/pkgs/servers/http/angie/console-light.nix
> @@ -0,0 +1,44 @@
> [...]
> +    mkdir -p $doc/share/doc/angie-console-light
> +    mv ./LICENSE $doc/share/doc/angie-console-light
> +
> +    # Create static gzip and brotli files
> +    find -L $out -type f -regextype posix-extended -iregex '.*\.(html|js|txt)' \
> +      -exec gzip --best --keep --force {} ';' \
> +      -exec brotli --best --keep --no-copy-stat {} ';'
> +   '';

```suggestion
     runHook postInstall
   '';
```
