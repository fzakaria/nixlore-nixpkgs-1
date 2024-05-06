From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpunit: 11.1.1 -> 11.1.3
Date: Mon, 06 May 2024 16:07:40 +0000
Message-ID: <309593.rc1591231454@nixpkgs.nixlore.dev>
In-Reply-To: <309593.rc1591222886@nixpkgs.nixlore.dev>
References: <309593@nixpkgs.nixlore.dev> <309593.rc1591222886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309593#discussion_r1591231454
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/phpunit/package.nix b/pkgs/by-name/ph/phpunit/package.nix
> @@ -1,27 +1,30 @@
> [...]
>      rev = finalAttrs.version;
> -    hash = "sha256-aS2mQeE8WnEaTexl8qhhfGyi1MP48s6fjrTXkVLq1LU=";
> +    hash = "sha256-Wq2k44WpUhDhSyIx8ofn/jUR7FS3zn2CCe4OiFKHXEA=";
>    };
>  
>    vendorHash = "sha256-kjMJCrMG08AXX662GAR5+V6w1+WOv8F9r6ONIOowP8Q=";
>  
> +  passthru.updateScript = nix-update-script { };

Let's keep this for now. Then I'd like to build an  updatescript for the packages that need a lock file replacement. We can then check if a `composerLock` attribute exists, if it does run the script, otherwise run the line above.

If we add that to `buildComposerProject` we pretty much have automated updates for all packages that use `buildComposerProject`.

Besides that I'd like to just try this by itself first and see if the bot picks it up the next time. It should because the nixpkgs manual says so, but I'd still like to see it :)
