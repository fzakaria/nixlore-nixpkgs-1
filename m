From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tsnet-serve: init at 1.3.2
Date: Mon, 30 Jun 2025 05:07:30 +0000
Message-ID: <421056.rc2174229244@nixpkgs.nixlore.dev>
In-Reply-To: <421056.patch.578ed1916be7@nixpkgs.nixlore.dev>
References: <421056@nixpkgs.nixlore.dev> <421056.patch.578ed1916be7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421056#discussion_r2174229244
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ts/tsnet-serve/package.nix b/pkgs/by-name/ts/tsnet-serve/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    ldflags+=" -X main.revision=$(cat ldflags_revision)"
> +    ldflags+=" -X main.buildDate=$(cat ldflags_buildDate)"
> +  '';
> +
> +  meta = {
> +    description = "Expose HTTP applications to a Tailscale Tailnet network";
> +    homepage = "https://github.com/shayne/tsnet-serve";
> +    changelog = "https://github.com/shayne/tsnet-serve/releases/tag/${src.tag}";

```suggestion
    changelog = "https://github.com/shayne/tsnet-serve/releases/tag/${finalAttrs.src.tag}";
```
