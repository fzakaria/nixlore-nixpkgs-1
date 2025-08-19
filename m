From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dness: init at 0.5.7
Date: Tue, 19 Aug 2025 13:07:39 +0000
Message-ID: <411007.c3200692313@nixpkgs.nixlore.dev>
In-Reply-To: <411007@nixpkgs.nixlore.dev>
References: <411007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411007#issuecomment-3200692313
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @yzhou216 Thanks for the quick review! I pushed up more changes with your corrections. I ran into a problem relating to dropping `pname` in favor of `name` when it came to `versionCheckHook`. This is the error I got:
> 
> ```
>        > Executing versionCheckPhase
>        > both $pname and $versionCheckProgram are empty, so we don't know which program to run the versionCheckPhase upon
> ```
> 
> If I simply use `pname`, over `name` the problem goes away.
> 
> I don't have a preference on which direction to go with the fix, but is it critical to favor `name`? I thought generally `name` was a computed composition of `pname` and `version`, with the possibility of being overwritten by the derivation author.

Yes, `pname` should be used here.  Sorry, I didn't catch that when I was reviewing.  I think `versionCheckHook` looks at `pname` and `meta.mainProgram` for the executable name by default.
