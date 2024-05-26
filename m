From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] angie: add withAcme option
Date: Sun, 26 May 2024 06:59:25 +0000
Message-ID: <299546.rc1615061308@nixpkgs.nixlore.dev>
In-Reply-To: <299546.rc1614900859@nixpkgs.nixlore.dev>
References: <299546@nixpkgs.nixlore.dev> <299546.rc1614900859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299546#discussion_r1615061308
X-GitHub-Login: drupol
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

Not that I have seen so far or know of.

In your changes, you're wrapping twice the value in a list, that's precisely why I request a change.

I wouldn't recommend using lib.optional here.
