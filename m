From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/factorio: disable builting mods introduced with Factorio Space Age
Date: Mon, 24 Mar 2025 12:30:55 +0000
Message-ID: <392183.c2747969959@nixpkgs.nixlore.dev>
In-Reply-To: <392183@nixpkgs.nixlore.dev>
References: <392183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392183#issuecomment-2747969959
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This might just be a config issue.
> > Try adding this to factorio.json:
> > ```
> >     "mods": 
> >     [
> >       
> >       {
> >         "name": "base",
> >         "enabled": true
> >       },
> >       
> >       {
> >         "name": "elevated-rails",
> >         "enabled": false
> >       },
> >       
> >       {
> >         "name": "quality",
> >         "enabled": false
> >       },
> >       
> >       {
> >         "name": "space-age",
> >         "enabled": false
> >       }
> >     ]
> > ```
> 
> You mean mod-list.json? Or this in the nix config?

Yes, in the config. Specifically in extraSettingsFile (less nix-y), or an equivalent in Nix syntax in the extraSettings attrset. The DLC are technically mods but built-in.

If you're actually using mods it might make sense to use the extraSettings attrset since it'll all get merged cleanly.


Here's the options for factorio the service: https://search.nixos.org/options?channel=unstable&show=services.factorio.extraSettings&from=0&size=50&sort=relevance&type=packages&query=factorio
