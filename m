From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] angie: add withAcme option
Date: Sun, 26 May 2024 07:08:06 +0000
Message-ID: <299546.rc1615072804@nixpkgs.nixlore.dev>
In-Reply-To: <299546.rc1614900859@nixpkgs.nixlore.dev>
References: <299546@nixpkgs.nixlore.dev> <299546.rc1614900859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299546#discussion_r1615072804
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/angie/default.nix b/pkgs/servers/http/angie/default.nix
> @@ -3,21 +3,25 @@
> [...]
> +    hash = "sha256-pSBy+Gv3rSa0WqQOxLHM0V03/vLqvOYBGxrjY9qsBfQ=";
>    };
>  
> -  configureFlags = lib.optional withQuic [
> +  configureFlags = lib.optionals withAcme [
> +    "--with-http_acme_module"
> +    "--http-acme-client-path=/var/lib/nginx/acme"
> +  ] ++ lib.optional withQuic [

In Nginx uses `lib.optional` and `lib.optionals` too:
```nix
  ] ++ lib.optionals withPerl [
    "--with-http_perl_module"
    "--with-perl=${perl}/bin/perl"
    "--with-perl_modules_path=lib/perl5"
  ] ++ lib.optional withSlice "--with-http_slice_module"
    ++ lib.optional (gd != null) "--with-http_image_filter_module"
    ++ lib.optional (geoip != null) "--with-http_geoip_module"
    ++ lib.optional (withStream && geoip != null) "--with-stream_geoip_module"
    ++ lib.optional (with stdenv.hostPlatform; isLinux || isFreeBSD) "--with-file-aio"
    ++ configureFlags
    ++ map (mod: "--add-module=${mod.src}") modules;

```
