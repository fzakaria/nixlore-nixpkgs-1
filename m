From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appdaemon: 4.2.1 -> 4.4.2
Date: Mon, 11 Dec 2023 03:26:36 +0000
Message-ID: <273465.rc1421908791@nixpkgs.nixlore.dev>
In-Reply-To: <273465.rc1421906800@nixpkgs.nixlore.dev>
References: <273465@nixpkgs.nixlore.dev> <273465.rc1421906800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273465#discussion_r1421908791
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/appdaemon.nix b/pkgs/servers/home-assistant/appdaemon.nix
> @@ -5,53 +5,47 @@
> [...]
> -    hash = "sha256-4sN0optkMmyWb5Cd3F7AhcXYHh7aidJE/bieYMEKgSY=";
> +    hash = "sha256-T3InE4J4qYeFJTq6nrW8y5BOA7Z0n3t9eVpl641r/xk=";
>    };
>  
>    postPatch = ''
>      # relax dependencies
> -    sed -i 's/==/>=/' requirements.txt
> +    sed -i 's/~=/>=/' pyproject.toml

I wasn't sure either. My guess was that the dependency versions specified using `>=` and `<` rather than `~=` have actual significance.
