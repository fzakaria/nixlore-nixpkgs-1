From: "badele" <badele@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: adguardhome bind_port has no effect
Date: Tue, 09 Jan 2024 22:08:52 +0000
Message-ID: <278601.c1883881332@nixpkgs.nixlore.dev>
In-Reply-To: <278601@nixpkgs.nixlore.dev>
References: <278601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278601#issuecomment-1883881332
X-GitHub-Login: badele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @aquinary They changed the option to `http.address` since v0.107.36 (see https://github.com/AdguardTeam/AdGuardHome/wiki/Configuration#configuration-file)
> 
> This should work
> 
> ```nix
> services.adguardhome = {
>   enable = true;
>   openFirewall = true;
>   settings = {
>     bind_port = 7777;
>     http.address = "0.0.0.0:7777";
>     schema_version = 20;
>   };
> };
> ```
> 

I can confirm that it works! 

Thanks for this solution, it will allow me to wait for the PR :)
