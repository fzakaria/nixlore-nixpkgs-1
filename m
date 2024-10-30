From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ffmpeg: add avs2/3 options
Date: Wed, 30 Oct 2024 13:40:16 +0000
Message-ID: <337010.rc1822663957@nixpkgs.nixlore.dev>
In-Reply-To: <337010.patch.2d6d7a58d88b@nixpkgs.nixlore.dev>
References: <337010@nixpkgs.nixlore.dev> <337010.patch.2d6d7a58d88b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337010#discussion_r1822663957
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xavs2/package.nix b/pkgs/by-name/xa/xavs2/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    owner = "pkuvcl";
> +    repo = "xavs2";
> +    rev = "refs/tags/${finalAttrs.version}";
> +    hash = "sha256-4w/WTXvRQbohKL+YALQCCYglHQKVvehlUYfitX/lLPw=";
> +  };
> +
> +  env.NIX_CFLAGS_COMPILE = toString [
> +    # Fixes compile error on darwin

Nit:

```suggestion
  env.NIX_CFLAGS_COMPILE = toString (lib.optionals stdenv.isDarwin [
    # Fixes compile error on darwin
```
