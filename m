From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rimsort: init at 1.0.6.2-hf-unstable-2024-04-26
Date: Mon, 22 Apr 2024 23:58:23 +0000
Message-ID: <304943.c2071143700@nixpkgs.nixlore.dev>
In-Reply-To: <304943@nixpkgs.nixlore.dev>
References: <304943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304943#issuecomment-2071143700
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > since some users dont need SteamCMD and such.
> 
> not sure how I feel about making it a module primarily because even though some user's indeed won't need to use steamcmd, it doesn't align with how the real project is packaged - since on pretty much any non-nix distro everything builtin to rimsort to download steamcmd and such will just work, it'd be expected that it just works
> 
> im not entirely opposed to it though. i just dont like it. im trying to find any official guidance on when I might want to actually make something a module vs not.
> 
> a middle ground might be just making some features overrideable? e.g. `useSteamCmd ? true` in the inputs to just not include steamcmd as a dependency & to the rest.
> 
> i still don't love that specifically though because:
> 
>     * without my patch, rimsort will try to install steamcmd, which it just wont be able to run
> 
>     * with my patch but without steamcmd as a dep, it'll look for a file that doesn't exist. maybe that's better, since the user should know they explicitly turned off steamcmd in an override? idk
> 
> 
> edit: worded differently, my mental model has been that modules are more for when there will be some complex configuration or integration with other programs/services that we want to make simpler, and overrides for more program specific options
> 
> but in this case i still dont like the override because the design of rimsort sort of assumes everything either is there or can just be downloaded on the fly, i.e. id be happier with that option if rimsort itself knew that it shouldn't show steamcmd options or a download button for it

You should join the Rimsort Discord since it would be easier to communicate there than clogging this github thread lol
