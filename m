From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olympus{,-unwrapped}: init at 25.04.20.01
Date: Sun, 22 Dec 2024 19:17:04 +0000
Message-ID: <309327.rc1895030142@nixpkgs.nixlore.dev>
In-Reply-To: <309327.patch.3be662c31b6c@nixpkgs.nixlore.dev>
References: <309327@nixpkgs.nixlore.dev> <309327.patch.3be662c31b6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309327#discussion_r1895030142
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/olympus/package.nix b/pkgs/by-name/ol/olympus/package.nix
> @@ -0,0 +1,172 @@
> [...]
> +  '';
> +
> +  # Hack Olympus.Sharp.bin.{x86,x86_64} to use system mono.
> +  # This was proposed by @0x0ade on discord.gg/celeste.
> +  # https://discord.com/channels/403698615446536203/514006912115802113/827507533962149900
> +  postBuild = ''
> +    dotnet_out=sharp/bin/Release/net452
> +    dotnet_out=$dotnet_out/$(ls $dotnet_out)

I recently learned that we should avoid parsing the output of `ls` ([source](https://mywiki.wooledge.org/ParsingLs)).
