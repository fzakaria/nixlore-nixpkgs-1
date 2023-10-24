From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/sway: add enableRealtime option"
Date: Tue, 24 Oct 2023 20:41:12 +0000
Message-ID: <263206.c1778003764@nixpkgs.nixlore.dev>
In-Reply-To: <263206@nixpkgs.nixlore.dev>
References: <263206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263206#issuecomment-1778003764
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > For a counter point, this is recommended by upstream
> 
> Actually is it? Where? 

The PR that implements this talk about maintainers adding this to the package, and from what I see at least Arch is doing this by default.

> > We should keep the option and improve later instead of removing it.
> 
> We could just introduce it again if we actually figure how to "improve" it.
> I'm not against having something like this in the future.

I think we should do this right now instead of postponing this further. Release 1.8 (the one that implements this) is already a few months old.

> > Maybe just reimplement this option using PAM limits and keep disabled by default since I think people should at least understand the implications of raising the PAM limit level before applying.
> 
> Simply raising login limits for all users through the option also sounds questionable, looking at the only another module that sets limits for a group, [seems to be jack](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/audio/jack.nix), requiring a custom group doesn't look that good too.
> Plus need to figure out how would this be overridden by users.
> 
> Well, let's wait for more opinions. 

I would say keep this option and document the short comings. You don't have to worry about overriding if this is implemented as an option, because if it causes conflicts you just disable it.
