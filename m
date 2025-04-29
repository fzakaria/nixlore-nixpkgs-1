From: "zh4ngx" <zh4ngx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimageTools: passthru postExtract option to wrapType2
Date: Tue, 29 Apr 2025 22:56:59 +0000
Message-ID: <399356.c2840417323@nixpkgs.nixlore.dev>
In-Reply-To: <399356@nixpkgs.nixlore.dev>
References: <399356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399356#issuecomment-2840417323
X-GitHub-Login: zh4ngx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure if wrapType2 is intended to work like that.
> 
> I would argue that in cases where you need postExtract the package is more readable if extract and wrapAppImage are separated instead of using wrapType2.
> 
> I would say I did not work around the "missing" postExtract argument but used extract and wrapAppImage together as intended.
> 
> Is wrapType2 going to be deprecated?

I agree that it is more readable to not hide `extract` inside `wrapType2` or at least name accordingly.

> At the moment the wrapType2 / extract combination is a bit of a footgun.
> 
> If you specify a postExtract for the extract invocation, the wrapType2 invocation will extract the src again, without respecting the postExtract. In my opinion the correct fix would be to make it unnecessary to use both `wrapType2` and `extract` in the same derivation, but that is a bit tricky.

Do we want to use @timon-schelling's method in #401415 as the canonical way to handle the case of `postExtract` (+ `nix-update` when applicable)? I'm in favor of removing extra layers of indirection and standardizing around common patterns, if that's what you're suggesting.

@gvolpe created `postExtract` - any thoughts?
