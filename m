From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libpqxx: 7.7.5 -> 7.9.2
Date: Sat, 16 Nov 2024 15:16:01 +0000
Message-ID: <356414.rc1844995935@nixpkgs.nixlore.dev>
In-Reply-To: <356414.patch.038f8684d00b@nixpkgs.nixlore.dev>
References: <356414@nixpkgs.nixlore.dev> <356414.patch.038f8684d00b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356414#discussion_r1844995935
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libpqxx/package.nix b/pkgs/by-name/li/libpqxx/package.nix
> @@ -8,25 +8,26 @@
> [...]
>    nativeBuildInputs = [
> +    postgresql.dev
>      python3
>    ];
>  
>    buildInputs = [
> -    postgresql
> +    postgresql.lib

I think those changes should be in the "split outputs" commit, because they are not required by the update itself. But they share the same basic idea: Reduce the closure size.
