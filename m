From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] caddy: add suport for compiling Caddy with plugins
Date: Fri, 29 Nov 2024 18:36:16 +0000
Message-ID: <358586.rc1863847576@nixpkgs.nixlore.dev>
In-Reply-To: <358586.patch.4642e27d9ac8@nixpkgs.nixlore.dev>
References: <358586@nixpkgs.nixlore.dev> <358586.patch.4642e27d9ac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358586#discussion_r1863847576
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caddy/package.nix b/pkgs/by-name/ca/caddy/package.nix
> @@ -61,12 +65,82 @@ buildGoModule {
> [...]
> +          version = finalAttrs.version;
> +
> +          nativeBuildInputs = [
> +            go
> +            xcaddy
> +            cacert
> +          ];
> +          unpackPhase = "true";

```suggestion
          dontUnpack = true;
```
