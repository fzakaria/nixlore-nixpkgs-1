From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/libinput: Allow 'custom' acceleration profile
Date: Sun, 12 May 2024 15:01:31 +0000
Message-ID: <310631.c2106278111@nixpkgs.nixlore.dev>
In-Reply-To: <310631@nixpkgs.nixlore.dev>
References: <310631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310631#issuecomment-2106278111
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Looks good, but is there any way for the user to define what the acceleration function _actually_ is in Nix?
> > 
> > 
> > This can be done with `services.xserver.libinput.(mouse/touchpad).additionalOptions` by using the relevan libinput options like `Option "AccelStepMotion"` and `Option "AccelPointsMotion"`. The problem was that the `AccelProfile` enum is forced to _always_ have a value, which couldn't be overridden via `additionalOptions`. So you could define an acceleration function, but couldn't set libinput to use the `custom` profile.
> 
> Hm, I see! I would then suggest to add those options (step motion and points motion) to the module too if feasible, and mention those options in the custom profile's description. It should also be possible then to set the profile to custom by default, if those options were set.
> 
> Worst case, just mention those raw options and tell people to add them to their `additionalOptions` if they want the custom profile to do anything.

I added all the options relevant to custom accel functions. I held off on making `accelProfile` automatically change to "custom", because the only way I know of doing that would be to change the default value to some conditional mess with all six options being checcked for a non-null value.

E: If there's a better way, or that solution is indeed desired, I can ofc implement it.
