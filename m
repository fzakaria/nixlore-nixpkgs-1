From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ptunnel: init at 0.72
Date: Sun, 18 Feb 2024 09:29:04 +0000
Message-ID: <289636.rc1493703232@nixpkgs.nixlore.dev>
In-Reply-To: <289636.patch.2dd5557a26c1@nixpkgs.nixlore.dev>
References: <289636@nixpkgs.nixlore.dev> <289636.patch.2dd5557a26c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289636#discussion_r1493703232
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pt/ptunnel/package.nix b/pkgs/by-name/pt/ptunnel/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://www.cs.uit.no/~daniels/PingTunnel/PingTunnel-${finalAttrs.version}.tar.gz";
> +    hash = "sha256-sxj3qn2IkYtiadBUp+JvBPl9iHD0e9Sadsssmcc0B6Q=";
> +  };
> +
> +  makeFlags = [
> +    "prefix=${placeholder "out"}"

```suggestion
    "prefix=$(out)"
    "CC=cc"
```

minor nit: placeholder "out" is fine, but in makeFlags, can use make syntax and just set `prefix=$(out)`.

there is no `gcc` on default darwin stdenv but can just set `CC=cc` and that will find the c compiler for darwin and linux
