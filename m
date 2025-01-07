From: "athyfr" <athyfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module request: services.speechd configuration options
Date: Tue, 07 Jan 2025 02:01:58 +0000
Message-ID: <371533.c2574249879@nixpkgs.nixlore.dev>
In-Reply-To: <371533@nixpkgs.nixlore.dev>
References: <371533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371533#issuecomment-2574249879
X-GitHub-Login: athyfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the proposal. Unfortunately, I do not think it is tenable or even worthwhile to implement this at this point.
> 
>     * I am afraid we do not have the capacity to maintain all the configuration keys.
>       
>       * For that reason, we are moving towards generic settings options as per [[RFC 0042] NixOS settings options rfcs#42](https://github.com/NixOS/rfcs/pull/42)
>         
>         * But the speechd configuration do not map well onto Nix attribute sets
> 
>     * speechd might become obsolete with https://project-spiel.org/
> 
> 
> Your best bet for now is probably adding `--sysconfigdir=/etc` to `configureFlags` in `speechd`, `sysconfigdir=${placeholder "out"}/etc` to `installFlags` and then set `environment.etc."speech-dispatcher/speechd.conf"` NixOS option to whatever config you want.
> 
> If you want to get this into Nixpkgs, you will probably also want add to the `speechd.nix` NixOS module, `mkDefault` pointing the `environment.etc` to the corresponding file in the `speechd` package so that it works out of the box too. This will not be needed if `speechd` works without the config file installed to `/etc`. Alternately, you could ask upstream to make it work without a config in `/etc`.

Alright, good to know!

I suppose I'll configure it manually for now, thanks!
