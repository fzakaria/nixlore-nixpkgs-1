From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] angie: add withAcme option
Date: Sun, 26 May 2024 07:03:07 +0000
Message-ID: <299546.rc1615070989@nixpkgs.nixlore.dev>
In-Reply-To: <299546.rc1614900859@nixpkgs.nixlore.dev>
References: <299546@nixpkgs.nixlore.dev> <299546.rc1614900859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299546#discussion_r1615070989
X-GitHub-Login: Aleksanaa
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

```
nix-repl> :p lib.optional true [ "something" ]
[
  [ "something" ]
]

nix-repl> :p lib.optionals true [ "something" ]
[ "something" ]
```
