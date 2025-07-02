From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tsnet-serve: init at 1.3.2
Date: Wed, 02 Jul 2025 20:01:56 +0000
Message-ID: <421056.rc2180873957@nixpkgs.nixlore.dev>
In-Reply-To: <421056.patch.578ed1916be7@nixpkgs.nixlore.dev>
References: <421056@nixpkgs.nixlore.dev> <421056.patch.578ed1916be7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421056#discussion_r2180873957
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ts/tsnet-serve/package.nix b/pkgs/by-name/ts/tsnet-serve/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  vendorHash = "sha256-29u6OFErZXI/oWLJIB4oyvr+hNMQPKREtm2OlnyL+6Y=";
> +
> +  # Add version information fetched from the repository to ldflags.
> +  ldflags = [
> +    "-X main.version=v${finalAttrs.version}"
> +  ];
> +  preBuild = ''
> +    ldflags+=" -X main.revision=${finalAttrs.src.rev}"

```suggestion
    ldflags+=" -X main.revision=$(cat ldflags_revision)"
```
And this one's actually better, cuz `src.rev` gets set to the tag value
